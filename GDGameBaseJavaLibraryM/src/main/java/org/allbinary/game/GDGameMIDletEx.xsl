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
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameMIDlet</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
#
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
#
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
#
# Created By: Travis Berthelot
# 
# Generated Code Do Not Modify
# package org.allbinary.game

defmodule GDGameMIDlet do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: SpecialDemoGameMidlet
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_createGDGamePhase1CanvasRunnableInterface), do: AllBinaryGameLayerManager
  def jparam_type(:jm_createGameCanvasRunnable), do: AllBinaryGameLayerManager
  def jparam_type(:jm_createGDGameTitleCanvasRunnableInterface), do: AllBinaryGameLayerManager
  def jparam_type(:jm_setDisplay), do: Displayable
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :gameTickTimeDelayHelper, nil)
    JR.put(this, :gameGlobalsFactory, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :gameTickTimeDelayHelper, GameTickTimeDelayHelperFactory.jm_getInstance())
        JR.rput(this, :gameGlobalsFactory, GameGlobalsFactory.jm_getInstance())
    nil
  end


  def jnew(p_clientInformationFactory) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_clientInformationFactory)
    this
  end

  def jinit(this, p_clientInformationFactory) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
        SpecialDemoGameMidlet.jinit(this, p_clientInformationFactory, JR.get(LicenseLoadingTypeFactory.jm_getIntance(), :OTHER), LicensedDemoSetupFactory.jnew(), LicenseCheckRunnableFactory.jnew())
        GDGameMIDlet.jinitfields(this)
        l_SIZE = 26
        l_groupNames = JR.anew(l_SIZE, nil)
        l_GROUP_ = "Group "
        l_stringBuilder = StringMaker.jnew()
        (jloop_n68696 = fn jloop_n68696, l_index -&gt;
          if (l_index &lt; l_SIZE) do
            JR.call(l_stringBuilder, :jm_delete, [0, JR.call(l_stringBuilder, :jm_length, [])])
            JR.aset(l_groupNames, l_index, JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [l_GROUP_]), :jm_appendint, [l_index]), :jm_toString, []))
            jloop_n68696.(jloop_n68696, JR.int32(l_index + 1))
          end
        end
        jloop_n68696.(jloop_n68696, 0))
        JR.call(GroupFactory.jm_getInstance(), :jm_init, [JR.int16(l_SIZE), l_groupNames])
        JR.call(GroupLayerManagerListener.jm_getInstance(), :jm_init, [l_SIZE])
        l_openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.jm_getInstance()
    end)
  end


  def jm_getHelpPaintable(this) do
    _ = this
    GDGameInputMappingHelpPaintable.jm_getInstance()
  end


  def jm_createDemoGameCanvasRunnableInterface(this) do
    _ = this
    JR.call(this, :jm_createGDGamePhase1CanvasRunnableInterface, [])
  end


  def jm_createGDGamePhase1CanvasRunnableInterface(this) do
    _ = this
    GDGamePhase1Canvas.jnew(JR.get(this, :abeClientInformation), this, JR.call(this, :jm_createGameLayerManager, []))
  end


  def jm_createGDGamePhase1CanvasRunnableInterface(this, p_allBinaryGameLayerManager) do
    _ = this
    GDGamePhase1Canvas.jnew(JR.get(this, :abeClientInformation), this, p_allBinaryGameLayerManager)
  end


  def jm_setGDGamePhase1CanvasRunnableInterface(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "setGDGamePhase1Canvas"])
        JR.call(ProgressCanvasFactory.jm_getInstance(), :jm_start, [])
        l_hashtable = JR.call(this, :jm_getStartStateHashtable, [])
        JR.call(this, :jm_setStartStateHashtable, [JR.get(StdUtil.jm_getInstance(), :NULL_TABLE)])
        JR.call(PrimaryThreadPool.jm_getInstance(), :jm_runTask, [GDGamePhase1CanvasRunnable.jnew(this, l_hashtable)])
    end)
  end


  def jm_createGameCanvasRunnable(this, p_allBinaryGameLayerManager) do
    _ = this
    JR.call(this, :jm_createGDGameTitleCanvasRunnableInterface, [p_allBinaryGameLayerManager])
  end


  def jm_createGDGameTitleCanvasRunnableInterface(this) do
    _ = this
    GDGameTitleCanvas.jnew(JR.get(this, :abeClientInformation), this, JR.call(this, :jm_createGameLayerManager, []))
  end


  def jm_createGDGameTitleCanvasRunnableInterface(this, p_allBinaryGameLayerManager) do
    _ = this
    GDGameTitleCanvas.jnew(JR.get(this, :abeClientInformation), this, p_allBinaryGameLayerManager)
  end


  def jm_setGDGameTitleCanvasRunnableInterface(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "setGDGameTitleCanvas"])
        JR.call(ProgressCanvasFactory.jm_getInstance(), :jm_start, [])
        l_hashtable = JR.call(this, :jm_getStartStateHashtable, [])
        JR.call(this, :jm_setStartStateHashtable, [JR.get(StdUtil.jm_getInstance(), :NULL_TABLE)])
        JR.call(PrimaryThreadPool.jm_getInstance(), :jm_runTask, [GDGameTitleCanvasRunnable.jnew(this, l_hashtable)])
    end)
  end


  def jm_createHighScoresCanvas(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_layerManager = JR.call(this, :jm_createGameLayerManager, [])
        throw({:jreturn, HighScoresCanvas.jnew(this, l_layerManager, JR.call(l_layerManager, :jm_getGameInfo, []), HighScoresPaintable.jnew(), NoHighScoresFactory.jm_getInstance(), HighScoresCanvasNoInputProcessorFactory.jnew())})
    end)
  end


  def jm_getHighestLevel(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        PreLogUtil.jm_put("******************Demo Level Limited To: 6", this, "getMaxLevel")
        throw({:jreturn, JR.call(LicenseLevelUtil.jm_getInstance(), :jm_getMaxLevel, [GDGameLayerManager.jstatic_MAX_LEVEL(), 6])})
    end)
  end


  def jm_createGameLayerManager(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_gameInfo = GameInfo.jnew(JR.get(GameTypeFactory.jm_getInstance(), :SINGLE_PLAYER), GameMode.jstatic_SERVER(), JR.get(PlayerTypesFactory.jm_getInstance(), :PLAYER_TYPE_ONE), JR.call(this, :jm_getHighestLevel, []), 1)
        l_basicColorFactory = BasicColorFactory.jm_getInstance()
        l_backgroundBasicColor = JR.get(l_basicColorFactory, :BLACK)
        l_foregroundBasicColor = JR.get(l_basicColorFactory, :WHITE)
        throw({:jreturn, GDGameLayerManager.jnew(l_backgroundBasicColor, l_foregroundBasicColor, l_gameInfo)})
    end)
  end


  def jm_mediaShutdown(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :START), this, "mediaShutdown - postStopGameCanvasRunnableInterface"])
        AllBinaryMediaManagerShutdown.jm_shutdown(EarlySoundsFactory.jm_getInstance())
        AllBinaryMediaManagerShutdown.jm_shutdown(GDGameSoundsFactory.jm_getInstance())
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.get(JR.get(this, :commonStrings), :END), this, "mediaShutdown - postStopGameCanvasRunnableInterface"])
    end)
  end


  def jm_setDisplay(this, p_newDisplay) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.rput(JR.get(this, :gameGlobalsFactory), :newDisplaybleTime, :os.system_time(:millisecond))
        JR.scall(SpecialDemoGameMidlet, :jm_setDisplay, [this, p_newDisplay])
    end)
  end


  def jm_startGameCanvasRunnableInterface(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.rput(JR.get(this, :gameGlobalsFactory), :newCanvas, true)
        JR.scall(SpecialDemoGameMidlet, :jm_startGameCanvasRunnableInterface, [this])
    end)
  end


  def jm_commandAction(this, p_command, p_displayable2) do
    JR.method(fn -&gt;
      _ = this
      f = JR.frame()
      _ = f
        try do
            l_gdGameCommandFactory = GDGameCommandFactory.jm_getInstance()
            l_displayable = JR.call(this, :jm_getCurrentDisplayable, [])
            if JR.instance_of(l_displayable, RunnableCanvas) do
                l_runnableCanvas = l_displayable
                JR.call(l_runnableCanvas, :jm_end2, [])
            end
            if JR.call(p_command, :jm_equals, [JR.get(l_gdGameCommandFactory, :PHASE1_GD_LAYOUT)]) do
                if JR.call(JR.get(this, :gameStartTimeHelper), :jm_isTimeTNT, []) do
                    JR.call(this, :jm_setGDGamePhase1CanvasRunnableInterface, [])
                else
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting Game Too Often", this, JR.get(MidletStrings.jm_getInstance(), :COMMAND_ACTION)])
                end
            else
                if JR.call(p_command, :jm_equals, [JR.get(l_gdGameCommandFactory, :TITLE_GD_LAYOUT)]) do
                if JR.call(JR.get(this, :gameStartTimeHelper), :jm_isTimeTNT, []) do
                    JR.call(this, :jm_setGDGameTitleCanvasRunnableInterface, [])
                else
                    JR.call(JR.get(this, :logUtil), :jm_putF, ["Starting Game Too Often", this, JR.get(MidletStrings.jm_getInstance(), :COMMAND_ACTION)])
                end
            else
                JR.scall(SpecialDemoGameMidlet, :jm_commandAction, [this, p_command, p_displayable2])
            end
            end
        catch
            jkind, jreason -&gt;
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) -&gt;
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, JR.get(MidletStrings.jm_getInstance(), :COMMAND_ACTION), JR.lget(f, :e)])
            if (p_command != JR.get(GameCommandsFactory.jm_getInstance(), :EXIT_COMMAND)) do
                JR.call(this, :jm_exitProgress, [false])
            end
                    true -&gt; throw({:jexception, jexception})
                end
        end
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
