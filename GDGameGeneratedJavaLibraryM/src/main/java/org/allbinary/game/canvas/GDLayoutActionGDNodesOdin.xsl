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
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Canvas
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.json.me.JSONTokener
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.commands.GameCommandsFactory
// jimport org.allbinary.game.GDGameCommandFactory
// jimport org.allbinary.game.GameInfo
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// jimport org.allbinary.game.input.GameInputProcessor
// jimport org.allbinary.game.input.InputFactory
// jimport org.allbinary.game.input.event.GameKeyEvent
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layout.GDObjectFactory
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layer.identification.GroupLayerManagerListener
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.game.layer.GDPrimitiveDrawing
// jimport org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// jimport org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// jimport org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
// jimport org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
// jimport org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
// jimport org.allbinary.game.physics.velocity.DragVelocityBehavior
// jimport org.allbinary.game.physics.velocity.NoDragVelocityBehavior
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.game.score.BasicHighScoresFactory
// jimport org.allbinary.game.score.HighScore
// jimport org.allbinary.game.score.HighScoreNamePersistanceSingleton
// jimport org.allbinary.game.score.HighScores
// jimport org.allbinary.game.score.HighScoresHelperBase
// jimport org.allbinary.game.score.HighScoresResultsListener
// jimport org.allbinary.game.score.displayable.HighScoreUtil
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.SmallBasicColorCacheFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.graphics.displayable.MyCanvas
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.graphics.displayable.command.MyCommandsFactory
// jimport org.allbinary.input.event.VirtualKeyboardEventHandler
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.layer.AllBinaryLayerManager
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.math.NoDecimalTrigTable
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.media.audio.PlayerComposite
// jimport org.allbinary.thread.SecondaryThreadPool
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.game.layer.behavior.PathFindingBehavior
// jimport org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
// jimport org.allbinary.thread.PathFindingThreadPool
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD0Action0GDNodes

// jclass GD0SpecialAnimationActionGDNodes extends SpecialAnimation
// jfield GD0SpecialAnimationActionGDNodes gdUtil gameGlobals gdExtensionGDNodes abeClientInformation
GD0SpecialAnimationActionGDNodes__sinit: i64 = 0;
GD0SpecialAnimationActionGDNodes__sv_instance: i64 = 0;
GD0SpecialAnimationActionGDNodes__sget_instance :: proc() -&gt; i64 { GD0SpecialAnimationActionGDNodes__clinit(); return GD0SpecialAnimationActionGDNodes__sv_instance; }
GD0SpecialAnimationActionGDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD0SpecialAnimationActionGDNodes__clinit(); GD0SpecialAnimationActionGDNodes__sv_instance = v; return v; }
GD0SpecialAnimationActionGDNodes__clinit :: proc() -&gt; i64 {
    if GD0SpecialAnimationActionGDNodes__sinit != 0 { return 0; }
    GD0SpecialAnimationActionGDNodes__sinit = 1;
    SpecialAnimation__clinit();
    GD0SpecialAnimationActionGDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD0SpecialAnimationActionGDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD0SpecialAnimationActionGDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationActionGDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationActionGDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD0SpecialAnimationActionGDNodes__uset_abeClientInformation(this, GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION());
    if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationActionGDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD0SpecialAnimationActionGDNodes__clinit();
        if jt(jb(GD0SpecialAnimationActionGDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD0SpecialAnimationActionGDNodes__sset_instance(GD0SpecialAnimationActionGDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD0SpecialAnimationActionGDNodes__sget_instance(); }
    return 0;
}
GD0SpecialAnimationActionGDNodes__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD0SpecialAnimationActionGDNodes__initFields(this);
        for {
            jm_putF_3(GD0SpecialAnimationActionGDNodes__uget_logUtil(this), jgetf_START(GD0SpecialAnimationActionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationActionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_scale: i64 = jgetf_scale(GD0LayoutUtil__s_getInstance_0());
            if jexc != 0 { break; }
            l_scaleLayout: i64 = 1;
            l_scaleTouchButtons: i64 = jd(1.0);
            l_globalImageResources: i64 = GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0();
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id0"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id1"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id2"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id3"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id4"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id5"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id6"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id7"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id8"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id9"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id10"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id11"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id12"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id13"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id14"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id15"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id16"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id17"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id18"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id19"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id20"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id21"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id22"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id23"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id24"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id25"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id26"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id27"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id28"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id29"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id30"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id31"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id32"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id33"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id34"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id35"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id36"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id37"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id38"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id39"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id40"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id41"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id42"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id43"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id44"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id45"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id46"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id47"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id48"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id49"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id50"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id51"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id52"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id53"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id54"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id55"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id56"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id57"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id58"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id59"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id60"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id61"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id62"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id63"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id64"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id65"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id66"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id67"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id68"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id69"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id70"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id71"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id72"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id73"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id74"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id75"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id76"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id77"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id78"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id79"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id80"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id81"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id82"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id83"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id84"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id85"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id86"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id87"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id88"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id89"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id90"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id91"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id92"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id93"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id94"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id95"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id96"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id97"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id98"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id99"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id100"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id101"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id102"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id103"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id104"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id105"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id106"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id107"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id108"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id109"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id110"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id111"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id112"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id113"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id114"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id115"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id116"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id117"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id118"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id119"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id120"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id121"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id122"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id123"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>(GD0Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id124"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id125"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id126"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id127"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id128"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>(GD0SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>(GD0Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            jm_putF_3(GD0SpecialAnimationActionGDNodes__uget_logUtil(this), jgetf_END(GD0SpecialAnimationActionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationActionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD0SpecialAnimationActionGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GD0SpecialAnimationActionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD0SpecialAnimationActionGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD0SpecialAnimationActionGDNodes__new_0 :: proc() -&gt; i64 {
    GD0SpecialAnimationActionGDNodes__clinit();
    this := jnew(jcid_GD0SpecialAnimationActionGDNodes, jsize_GD0SpecialAnimationActionGDNodes);
    GD0SpecialAnimationActionGDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Canvas
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.json.me.JSONTokener
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.AnimationBehavior
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.canvas.GameGlobalsFactory
// jimport org.allbinary.game.commands.GameCommandsFactory
// jimport org.allbinary.game.GDGameCommandFactory
// jimport org.allbinary.game.GameInfo
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.configuration.persistance.JSONPersistance
// jimport org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// jimport org.allbinary.game.input.GameInputProcessor
// jimport org.allbinary.game.input.InputFactory
// jimport org.allbinary.game.input.event.GameKeyEvent
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layout.GDObjectFactory
// jimport org.allbinary.game.layer.GDGameLayerFactory
// jimport org.allbinary.game.layer.identification.GroupLayerManagerListener
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.game.layer.GDPrimitiveDrawing
// jimport org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// jimport org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// jimport org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
// jimport org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
// jimport org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
// jimport org.allbinary.game.physics.velocity.DragVelocityBehavior
// jimport org.allbinary.game.physics.velocity.NoDragVelocityBehavior
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.game.score.BasicHighScoresFactory
// jimport org.allbinary.game.score.HighScore
// jimport org.allbinary.game.score.HighScoreNamePersistanceSingleton
// jimport org.allbinary.game.score.HighScores
// jimport org.allbinary.game.score.HighScoresHelperBase
// jimport org.allbinary.game.score.HighScoresResultsListener
// jimport org.allbinary.game.score.displayable.HighScoreUtil
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.SmallBasicColorCacheFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.graphics.displayable.MyCanvas
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.graphics.displayable.command.MyCommandsFactory
// jimport org.allbinary.input.event.VirtualKeyboardEventHandler
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.layer.AllBinaryLayerManager
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.math.NoDecimalTrigTable
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.media.audio.PlayerComposite
// jimport org.allbinary.thread.SecondaryThreadPool
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.game.layer.behavior.PathFindingBehavior
// jimport org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
// jimport org.allbinary.thread.PathFindingThreadPool
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.game.canvas.node.action.GD1Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD1Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD1Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD1Action0GDNodes
// jimport org.allbinary.game.canvas.node.action.GD1Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD1Action1GDNodes
// jimport org.allbinary.game.canvas.node.action.GD1Action0GDNodes

// jclass GD1SpecialAnimationActionGDNodes extends SpecialAnimation
// jfield GD1SpecialAnimationActionGDNodes gdUtil gameGlobals gdExtensionGDNodes abeClientInformation
GD1SpecialAnimationActionGDNodes__sinit: i64 = 0;
GD1SpecialAnimationActionGDNodes__sv_instance: i64 = 0;
GD1SpecialAnimationActionGDNodes__sget_instance :: proc() -&gt; i64 { GD1SpecialAnimationActionGDNodes__clinit(); return GD1SpecialAnimationActionGDNodes__sv_instance; }
GD1SpecialAnimationActionGDNodes__sset_instance :: proc(v: i64) -&gt; i64 { GD1SpecialAnimationActionGDNodes__clinit(); GD1SpecialAnimationActionGDNodes__sv_instance = v; return v; }
GD1SpecialAnimationActionGDNodes__clinit :: proc() -&gt; i64 {
    if GD1SpecialAnimationActionGDNodes__sinit != 0 { return 0; }
    GD1SpecialAnimationActionGDNodes__sinit = 1;
    SpecialAnimation__clinit();
    GD1SpecialAnimationActionGDNodes__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD1SpecialAnimationActionGDNodes__initFields :: proc(this: i64) -&gt; i64 {
    GD1SpecialAnimationActionGDNodes__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationActionGDNodes__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationActionGDNodes__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD1SpecialAnimationActionGDNodes__uset_abeClientInformation(this, GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION());
    if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationActionGDNodes__s_getInstance_0 :: proc() -&gt; i64 {
    GD1SpecialAnimationActionGDNodes__clinit();
        if jt(jb(GD1SpecialAnimationActionGDNodes__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD1SpecialAnimationActionGDNodes__sset_instance(GD1SpecialAnimationActionGDNodes__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD1SpecialAnimationActionGDNodes__sget_instance(); }
    return 0;
}
GD1SpecialAnimationActionGDNodes__init_0 :: proc(this: i64) -&gt; i64 {
        SpecialAnimation__init_1(this, AnimationBehavior__s_getInstance_0());
        if jexc != 0 { return 0; }
        GD1SpecialAnimationActionGDNodes__initFields(this);
        for {
            jm_putF_3(GD1SpecialAnimationActionGDNodes__uget_logUtil(this), jgetf_START(GD1SpecialAnimationActionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationActionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_scale: i64 = jgetf_scale(GD1LayoutUtil__s_getInstance_0());
            if jexc != 0 { break; }
            l_scaleLayout: i64 = 1;
            l_scaleTouchButtons: i64 = jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0));
            if jexc != 0 { break; }
            l_globalImageResources: i64 = GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0();
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id0"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>(GD1Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id1"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>(GD1Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id2"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>(GD1Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id3"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>(GD1Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id4"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>(GD1Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id5"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>(GD1Action1GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            if jt(jb(jr_aget(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this))) != 0)) {
                jthrow(RuntimeException__new_1(jr_str("</xsl:text><xsl:value-of select="$id6"/><xsl:text>")));
                if jexc != 0 { break; }
            }
            jr_aset(jgetf_nodeArray(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(GD1SpecialAnimationActionGDNodes__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>(GD1Action0GDNodes__s_getInstance_0()));
            if jexc != 0 { break; }
            jm_putF_3(GD1SpecialAnimationActionGDNodes__uget_logUtil(this), jgetf_END(GD1SpecialAnimationActionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationActionGDNodes__uget_commonStrings(this)));
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD1SpecialAnimationActionGDNodes__uget_logUtil(this), jgetf_EXCEPTION(GD1SpecialAnimationActionGDNodes__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD1SpecialAnimationActionGDNodes__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD1SpecialAnimationActionGDNodes__new_0 :: proc() -&gt; i64 {
    GD1SpecialAnimationActionGDNodes__clinit();
    this := jnew(jcid_GD1SpecialAnimationActionGDNodes, jsize_GD1SpecialAnimationActionGDNodes);
    GD1SpecialAnimationActionGDNodes__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
