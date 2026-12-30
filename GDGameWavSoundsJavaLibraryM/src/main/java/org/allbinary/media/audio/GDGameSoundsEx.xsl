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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSounds</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>#game
# Generated Code Do Not Modify
# package org.allbinary.media.audio

defmodule GDGameSounds do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BaseSoundsFactory
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :soundInterfaceArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :soundInterfaceArray, JR.anew(0, nil))
    nil
  end

  def jinit(this) do
    BaseSoundsFactory.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_init(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_index = 0
        l_list = BasicArrayListD.jnew()
        JR.call(l_list, :jm_add, [SelectSound.jm_getInstance()])
        JR.call(l_list, :jm_add, [ErrorSound.jm_getInstance()])
        l_gd0GameMusicFactory = GD0GameMusicFactory.jm_getInstance()
        JR.call(l_list, :jm_addAllList, [JR.get(l_gd0GameMusicFactory, :soundList)])
        l_gd0GameSoundsFactory = GD0GameSoundsFactory.jm_getInstance()
        JR.call(l_list, :jm_addAllList, [JR.get(l_gd0GameSoundsFactory, :soundList)])
        l_gd1GameMusicFactory = GD1GameMusicFactory.jm_getInstance()
        JR.call(l_list, :jm_addAllList, [JR.get(l_gd1GameMusicFactory, :soundList)])
        l_gd1GameSoundsFactory = GD1GameSoundsFactory.jm_getInstance()
        JR.call(l_list, :jm_addAllList, [JR.get(l_gd1GameSoundsFactory, :soundList)])
        l_size = JR.call(l_list, :jm_size, [])
        JR.rput(this, :soundInterfaceArray, JR.anew(l_size, nil))
        (jloop_n66597 = fn jloop_n66597, l_index2 -&gt;
          if (l_index2 &lt; l_size) do
            JR.aset(JR.get(this, :soundInterfaceArray), l_index2, JR.call(l_list, :jm_get, [l_index2]))
            jloop_n66597.(jloop_n66597, JR.int32(l_index2 + 1))
          end
        end
        jloop_n66597.(jloop_n66597, 0))
    end)
  end


  def jm_getSoundInterfaceArray(this) do
    _ = this
    JR.get(this, :soundInterfaceArray)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
