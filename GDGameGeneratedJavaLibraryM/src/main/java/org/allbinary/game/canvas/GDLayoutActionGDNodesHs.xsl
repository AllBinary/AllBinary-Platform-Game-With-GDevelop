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
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,Enemy,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD0SpecialAnimationActionGDNodes (module GD0SpecialAnimationActionGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, gdUtil, gameGlobals, gdExtensionGDNodes, abeClientInformation)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified Any -- same package or java.lang
import qualified GDGameGlobals -- same package or java.lang
import qualified GDGameSoftwareInfo -- same package or java.lang
import qualified GD0LayoutUtil -- same package or java.lang
import qualified GDGlobalSpecialAnimationImageResources -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified GameCommandsFactory -- org.allbinary.game.commands.GameCommandsFactory
import qualified GDGameCommandFactory -- org.allbinary.game.GDGameCommandFactory
import qualified GameInfo -- org.allbinary.game.GameInfo
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified GDPrimitiveDrawing -- org.allbinary.game.layer.GDPrimitiveDrawing
import qualified GDRectOnlyPrimitiveDrawing -- org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
import qualified GDPrimitiveDrawingLinesOnly -- org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
import qualified GDPrimitiveDrawingLinesOnlyAnimationFactory -- org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
import qualified GDPrimitiveDrawingAnimationFactory -- org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
import qualified GDRectOnlyPrimitiveDrawingAnimationFactory -- org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
import qualified DragVelocityBehavior -- org.allbinary.game.physics.velocity.DragVelocityBehavior
import qualified NoDragVelocityBehavior -- org.allbinary.game.physics.velocity.NoDragVelocityBehavior
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified BasicHighScoresFactory -- org.allbinary.game.score.BasicHighScoresFactory
import qualified HighScore -- org.allbinary.game.score.HighScore
import qualified HighScoreNamePersistanceSingleton -- org.allbinary.game.score.HighScoreNamePersistanceSingleton
import qualified HighScores -- org.allbinary.game.score.HighScores
import qualified HighScoresHelperBase -- org.allbinary.game.score.HighScoresHelperBase
import qualified HighScoresResultsListener -- org.allbinary.game.score.HighScoresResultsListener
import qualified HighScoreUtil -- org.allbinary.game.score.displayable.HighScoreUtil
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified ProgressCanvasFactory -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified MyCanvas -- org.allbinary.graphics.displayable.MyCanvas
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MyCommandsFactory -- org.allbinary.graphics.displayable.command.MyCommandsFactory
import qualified VirtualKeyboardEventHandler -- org.allbinary.input.event.VirtualKeyboardEventHandler
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified NoDecimalTrigTable -- org.allbinary.math.NoDecimalTrigTable
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified PlayerComposite -- org.allbinary.media.audio.PlayerComposite
import qualified SecondaryThreadPool -- org.allbinary.thread.SecondaryThreadPool
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified PathFindingBehavior -- org.allbinary.game.layer.behavior.PathFindingBehavior
import qualified CollidableDestroyableDamageableLayer -- org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import qualified PathFindingThreadPool -- org.allbinary.thread.PathFindingThreadPool
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action1GDNodes -- org.allbinary.game.canvas.node.action.GD0Action1GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes
import qualified GD0Action0GDNodes -- org.allbinary.game.canvas.node.action.GD0Action0GDNodes

default (Int, Int64, Double)

data GD0SpecialAnimationActionGDNodes = GD0SpecialAnimationActionGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    }

instance JavaNull GD0SpecialAnimationActionGDNodes where
    javaNull = javaNullRecord "GD0SpecialAnimationActionGDNodes"

instance JavaEquals GD0SpecialAnimationActionGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD0SpecialAnimationActionGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD0SpecialAnimationActionGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD0SpecialAnimationActionGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD0SpecialAnimationActionGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD0SpecialAnimationActionGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD0SpecialAnimationActionGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD0SpecialAnimationActionGDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) =&gt; JavaFieldOf.JFieldOf "abeClientInformation" GD0SpecialAnimationActionGDNodes a where
    jfieldOf object = object.abeClientInformation

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD0SpecialAnimationActionGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    abeClientInformation &lt;- newIORef javaNull
    let this = GD0SpecialAnimationActionGDNodes header_ base gdUtil gameGlobals gdExtensionGDNodes abeClientInformation
    jregisterLevel header_ this
    pure this

initFields_ :: GD0SpecialAnimationActionGDNodes -&gt; IO ()
initFields_ this = do
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.abeClientInformation ((javaCast (jget GDGameSoftwareInfo.tEMP_HACK_CLIENT_INFORMATION) :: AbeClientInformationInterface.AbeClientInformationInterface))
    pure ()


getInstance :: IO (GD0SpecialAnimationActionGDNodes)
getInstance = do
        readIORef GD0SpecialAnimationActionGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD0SpecialAnimationActionGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD0SpecialAnimationActionGDNodes.instance_) :: GD0SpecialAnimationActionGDNodes))

new_ :: IO GD0SpecialAnimationActionGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD0SpecialAnimationActionGDNodes -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
            scale &lt;- jpure ((jget ((jio (GD0LayoutUtil.getInstance))).scale))
            scaleLayout &lt;- jpure (1)
            scaleTouchButtons &lt;- jpure (1.0)
            globalImageResources &lt;- (GDGlobalSpecialAnimationImageResources.getInstanceOrCreate)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id3"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id4"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id5"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id6"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id7"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id7"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id8"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id8"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id9"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id9"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id10"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id10"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id11"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id11"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id12"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id12"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id13"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id13"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id14"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id14"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id15"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id15"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id16"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id16"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id17"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id17"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id18"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id18"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id19"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id19"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id20"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id20"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id21"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id21"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id22"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id22"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id23"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id23"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id24"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id24"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id25"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id25"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id26"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id26"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id27"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id27"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id28"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id28"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id29"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id29"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id30"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id30"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id31"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id31"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id32"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id32"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id33"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id33"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id34"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id34"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id35"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id35"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id36"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id36"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id37"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id37"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id38"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id38"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id39"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id39"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id40"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id40"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id41"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id41"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id42"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id42"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id43"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id43"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id44"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id44"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id45"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id45"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id46"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id46"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id47"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id47"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id48"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id48"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id49"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id49"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id50"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id50"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id51"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id51"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id52"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id52"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id53"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id53"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id54"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id54"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id55"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id55"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id56"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id56"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id57"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id57"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id58"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id58"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id59"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id59"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id60"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id60"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id61"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id61"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id62"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id62"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id63"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id63"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id64"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id64"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id65"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id65"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id66"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id66"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id67"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id67"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id68"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id68"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id69"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id69"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id70"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id70"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id71"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id71"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id72"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id72"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id73"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id73"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id74"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id74"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id75"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id75"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id76"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id76"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id77"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id77"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id78"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id78"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id79"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id79"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id80"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id80"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id81"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id81"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id82"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id82"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id83"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id83"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id84"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id84"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id85"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id85"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id86"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id86"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id87"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id87"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id88"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id88"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id89"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id89"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id90"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id90"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id91"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id91"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id92"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id92"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id93"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id93"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id94"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id94"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id95"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id95"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id96"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id96"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id97"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id97"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id98"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id98"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id99"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id99"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id100"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id100"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id101"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id101"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id102"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id102"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id103"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id103"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id104"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id104"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id105"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id105"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id106"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id106"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id107"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id107"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id108"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id108"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id109"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id109"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id110"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id110"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id111"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id111"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id112"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id112"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id113"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id113"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id114"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id114"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id115"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id115"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id116"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id116"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id117"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id117"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id118"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id118"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id119"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id119"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id120"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id120"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id121"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id121"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id122"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id122"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id123"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id123"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id124"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id124"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id125"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id125"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id126"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id126"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id127"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id127"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id128"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>)) (javaCast ((jget ((jio (GD0Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id128"/><xsl:text>)))
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


</xsl:text>
</xsl:template>

<xsl:template name="layout1part0">
<xsl:text>{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--objectsGroupsAsString=,
-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
module GD1SpecialAnimationActionGDNodes (module GD1SpecialAnimationActionGDNodes, module SpecialAnimation) where

import SpecialAnimation hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, instance_, gdUtil, gameGlobals, gdExtensionGDNodes, abeClientInformation)
import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float
import qualified Any -- same package or java.lang
import qualified GDGameGlobals -- same package or java.lang
import qualified GDGameSoftwareInfo -- same package or java.lang
import qualified GD1LayoutUtil -- same package or java.lang
import qualified GDGlobalSpecialAnimationImageResources -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified GDGlobals -- same package or java.lang
import qualified Canvas -- javax.microedition.lcdui.Canvas
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified Image -- javax.microedition.lcdui.Image
import qualified JSONArray -- org.json.me.JSONArray
import qualified JSONObject -- org.json.me.JSONObject
import qualified JSONTokener -- org.json.me.JSONTokener
import qualified AndroidUtil -- org.allbinary.AndroidUtil
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified GDConfig -- org.allbinary.game.layout.GDConfig
import qualified AnimationBehavior -- org.allbinary.animation.AnimationBehavior
import qualified SpecialAnimation -- org.allbinary.animation.special.SpecialAnimation
import qualified GameGlobalsFactory -- org.allbinary.canvas.GameGlobalsFactory
import qualified GameCommandsFactory -- org.allbinary.game.commands.GameCommandsFactory
import qualified GDGameCommandFactory -- org.allbinary.game.GDGameCommandFactory
import qualified GameInfo -- org.allbinary.game.GameInfo
import qualified GDExtensionGDNodes -- org.allbinary.game.canvas.GDExtensionGDNodes
import qualified GDStructure -- org.allbinary.game.configuration.persistance.GDStructure
import qualified JSONPersistance -- org.allbinary.game.configuration.persistance.JSONPersistance
import qualified AllBinaryGameCanvas -- org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
import qualified GameInputProcessor -- org.allbinary.game.input.GameInputProcessor
import qualified InputFactory -- org.allbinary.game.input.InputFactory
import qualified GameKeyEvent -- org.allbinary.game.input.event.GameKeyEvent
import qualified GDGameLayer -- org.allbinary.game.layer.GDGameLayer
import qualified GDNode -- org.allbinary.game.layout.GDNode
import qualified TempGameLayerUtil -- org.allbinary.game.layer.special.TempGameLayerUtil
import qualified GDObject -- org.allbinary.game.layout.GDObject
import qualified AllBinaryGameLayerManager -- org.allbinary.game.layer.AllBinaryGameLayerManager
import qualified GDObjectFactory -- org.allbinary.game.layout.GDObjectFactory
import qualified GDGameLayerFactory -- org.allbinary.game.layer.GDGameLayerFactory
import qualified GroupLayerManagerListener -- org.allbinary.game.layer.identification.GroupLayerManagerListener
import qualified GDConditionWithGroupActions -- org.allbinary.game.layer.special.GDConditionWithGroupActions
import qualified GDPrimitiveDrawing -- org.allbinary.game.layer.GDPrimitiveDrawing
import qualified GDRectOnlyPrimitiveDrawing -- org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
import qualified GDPrimitiveDrawingLinesOnly -- org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
import qualified GDPrimitiveDrawingLinesOnlyAnimationFactory -- org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
import qualified GDPrimitiveDrawingAnimationFactory -- org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
import qualified GDRectOnlyPrimitiveDrawingAnimationFactory -- org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
import qualified DragVelocityBehavior -- org.allbinary.game.physics.velocity.DragVelocityBehavior
import qualified NoDragVelocityBehavior -- org.allbinary.game.physics.velocity.NoDragVelocityBehavior
import qualified MyRandomFactory -- org.allbinary.game.rand.MyRandomFactory
import qualified BasicHighScoresFactory -- org.allbinary.game.score.BasicHighScoresFactory
import qualified HighScore -- org.allbinary.game.score.HighScore
import qualified HighScoreNamePersistanceSingleton -- org.allbinary.game.score.HighScoreNamePersistanceSingleton
import qualified HighScores -- org.allbinary.game.score.HighScores
import qualified HighScoresHelperBase -- org.allbinary.game.score.HighScoresHelperBase
import qualified HighScoresResultsListener -- org.allbinary.game.score.HighScoresResultsListener
import qualified HighScoreUtil -- org.allbinary.game.score.displayable.HighScoreUtil
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified ProgressCanvasFactory -- org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified SmallBasicColorCacheFactory -- org.allbinary.graphics.color.SmallBasicColorCacheFactory
import qualified BasicColorUtil -- org.allbinary.graphics.color.BasicColorUtil
import qualified MyCanvas -- org.allbinary.graphics.displayable.MyCanvas
import qualified GameTickDisplayInfoSingleton -- org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
import qualified MyCommandsFactory -- org.allbinary.graphics.displayable.command.MyCommandsFactory
import qualified VirtualKeyboardEventHandler -- org.allbinary.input.event.VirtualKeyboardEventHandler
import qualified MotionGestureEvent -- org.allbinary.input.motion.gesture.observer.MotionGestureEvent
import qualified AllBinaryLayerManager -- org.allbinary.layer.AllBinaryLayerManager
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified CommonSeps -- org.allbinary.string.CommonSeps
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified FileSystem -- org.allbinary.logic.io.file.FileSystem
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified Sound -- org.allbinary.media.audio.Sound
import qualified NoDecimalTrigTable -- org.allbinary.math.NoDecimalTrigTable
import qualified GameTickTimeDelayHelper -- org.allbinary.time.GameTickTimeDelayHelper
import qualified GameTickTimeDelayHelperFactory -- org.allbinary.time.GameTickTimeDelayHelperFactory
import qualified TimeDelayHelper -- org.allbinary.time.TimeDelayHelper
import qualified ArrayUtil -- org.allbinary.util.ArrayUtil
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TsUtil -- org.allbinary.TsUtil
import qualified PlayerComposite -- org.allbinary.media.audio.PlayerComposite
import qualified SecondaryThreadPool -- org.allbinary.thread.SecondaryThreadPool
import qualified GDBehaviorUtil -- org.allbinary.game.layer.behavior.GDBehaviorUtil
import qualified PathFindingBehavior -- org.allbinary.game.layer.behavior.PathFindingBehavior
import qualified CollidableDestroyableDamageableLayer -- org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
import qualified PathFindingThreadPool -- org.allbinary.thread.PathFindingThreadPool
import qualified SmallIntegerSingletonFactory -- org.allbinary.logic.math.SmallIntegerSingletonFactory
import qualified GDUtil -- org.allbinary.game.layout.GDUtil
import qualified GD1Action1GDNodes -- org.allbinary.game.canvas.node.action.GD1Action1GDNodes
import qualified GD1Action0GDNodes -- org.allbinary.game.canvas.node.action.GD1Action0GDNodes
import qualified GD1Action0GDNodes -- org.allbinary.game.canvas.node.action.GD1Action0GDNodes
import qualified GD1Action0GDNodes -- org.allbinary.game.canvas.node.action.GD1Action0GDNodes
import qualified GD1Action1GDNodes -- org.allbinary.game.canvas.node.action.GD1Action1GDNodes
import qualified GD1Action1GDNodes -- org.allbinary.game.canvas.node.action.GD1Action1GDNodes
import qualified GD1Action0GDNodes -- org.allbinary.game.canvas.node.action.GD1Action0GDNodes

default (Int, Int64, Double)

data GD1SpecialAnimationActionGDNodes = GD1SpecialAnimationActionGDNodes
    { header_ :: JavaHeader
    , base :: SpecialAnimation.SpecialAnimation
    , gdUtil :: IORef (GDUtil.GDUtil)
    , gameGlobals :: IORef (GDGameGlobals.GDGameGlobals)
    , gdExtensionGDNodes :: IORef (GDExtensionGDNodes.GDExtensionGDNodes)
    , abeClientInformation :: IORef (AbeClientInformationInterface.AbeClientInformationInterface)
    }

instance JavaNull GD1SpecialAnimationActionGDNodes where
    javaNull = javaNullRecord "GD1SpecialAnimationActionGDNodes"

instance JavaEquals GD1SpecialAnimationActionGDNodes where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq GD1SpecialAnimationActionGDNodes where
    (==) = jrecordEquals

instance JavaObjectClass GD1SpecialAnimationActionGDNodes where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.canvas.GD1SpecialAnimationActionGDNodes"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SpecialAnimation.SpecialAnimation) a =&gt; JavaFieldOf.JFieldOf n GD1SpecialAnimationActionGDNodes a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (GDUtil.GDUtil)) =&gt; JavaFieldOf.JFieldOf "gdUtil" GD1SpecialAnimationActionGDNodes a where
    jfieldOf object = object.gdUtil

instance (a ~ (GDGameGlobals.GDGameGlobals)) =&gt; JavaFieldOf.JFieldOf "gameGlobals" GD1SpecialAnimationActionGDNodes a where
    jfieldOf object = object.gameGlobals

instance (a ~ (GDExtensionGDNodes.GDExtensionGDNodes)) =&gt; JavaFieldOf.JFieldOf "gdExtensionGDNodes" GD1SpecialAnimationActionGDNodes a where
    jfieldOf object = object.gdExtensionGDNodes

instance (a ~ (AbeClientInformationInterface.AbeClientInformationInterface)) =&gt; JavaFieldOf.JFieldOf "abeClientInformation" GD1SpecialAnimationActionGDNodes a where
    jfieldOf object = object.abeClientInformation

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

newRecord_ :: IO GD1SpecialAnimationActionGDNodes
newRecord_ = do
    base &lt;- SpecialAnimation.newRecord_
    let header_ = base.header_
    gdUtil &lt;- newIORef javaNull
    gameGlobals &lt;- newIORef javaNull
    gdExtensionGDNodes &lt;- newIORef javaNull
    abeClientInformation &lt;- newIORef javaNull
    let this = GD1SpecialAnimationActionGDNodes header_ base gdUtil gameGlobals gdExtensionGDNodes abeClientInformation
    jregisterLevel header_ this
    pure this

initFields_ :: GD1SpecialAnimationActionGDNodes -&gt; IO ()
initFields_ this = do
    jset this.gdUtil =&lt;&lt; (GDUtil.getInstance)
    jset this.gameGlobals =&lt;&lt; (GDGameGlobals.getInstance)
    jset this.gdExtensionGDNodes =&lt;&lt; (GDExtensionGDNodes.getInstance)
    jset this.abeClientInformation ((javaCast (jget GDGameSoftwareInfo.tEMP_HACK_CLIENT_INFORMATION) :: AbeClientInformationInterface.AbeClientInformationInterface))
    pure ()


getInstance :: IO (GD1SpecialAnimationActionGDNodes)
getInstance = do
        readIORef GD1SpecialAnimationActionGDNodes.instance_ &gt;&gt;= \javaGuardValue_ -&gt; when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue &lt;- (fmap jtoObject (new_))
            jset GD1SpecialAnimationActionGDNodes.instance_ (assignedValue)
        jpure ((javaCast (jget GD1SpecialAnimationActionGDNodes.instance_) :: GD1SpecialAnimationActionGDNodes))

new_ :: IO GD1SpecialAnimationActionGDNodes
new_ = do
    this &lt;- newRecord_
    init_ this
    pure this

init_ :: GD1SpecialAnimationActionGDNodes -&gt; IO ()
init_ this = do
        SpecialAnimation.init_1 this.base (jio (AnimationBehavior.getInstance))
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Exception.handle (\(e :: JavaException) -&gt; do
            Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR) e)
            ) $ do
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
            scale &lt;- jpure ((jget ((jio (GD1LayoutUtil.getInstance))).scale))
            scaleLayout &lt;- jpure (1)
            scaleTouchButtons &lt;- (GDConfig.getGameScale ((jio (GDConfig.getInstance))) (1.0) (1.0) (1.0))
            globalImageResources &lt;- (GDGlobalSpecialAnimationImageResources.getInstanceOrCreate)
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id0"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)) (javaCast ((jget ((jio (GD1Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id0"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id1"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)) (javaCast ((jget ((jio (GD1Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id1"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id2"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)) (javaCast ((jget ((jio (GD1Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id2"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id3"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)) (javaCast ((jget ((jio (GD1Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id3"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id4"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)) (javaCast ((jget ((jio (GD1Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id4"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id5"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)) (javaCast ((jget ((jio (GD1Action1GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id5"/><xsl:text>)))
            when ((jindex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>))) /= javaNull) $ do
                javaThrow ((JavaException "RuntimeException" "</xsl:text><xsl:value-of select="$id6"/><xsl:text>"))
            jsetIndex ((jget ((jget (this).gameGlobals)).nodeArray)) ((jget ((jget (this).gameGlobals)).nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>)) (javaCast ((jget ((jio (GD1Action0GDNodes.getInstance))).nODE_</xsl:text><xsl:value-of select="$id6"/><xsl:text>)))
            Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eND) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cONSTRUCTOR))
        pure ()


</xsl:text>
</xsl:template>
</xsl:stylesheet>
