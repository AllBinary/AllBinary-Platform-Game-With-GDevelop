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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.gd.resource

defmodule GDResources do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(:jm_getInstance, 0), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil

def jstatic_instance(), do: JR.static_get(__MODULE__, :instance, fn -&gt; nil end)
  def jstatic_set_instance(value), do: JR.static_put(__MODULE__, :instance, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :instance, fn -&gt; jstatic_set_instance(GDResources.jnew()) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :currentLayoutRequiredTotal, 0)
    JR.put(this, :BLANK, nil)
    JR.put(this, :BASE, nil)
    JR.put(this, :LEFT, nil)
    JR.put(this, :RIGHT, nil)
    JR.put(this, :FIRE, nil)
    JR.put(this, :BG_2, nil)
    JR.put(this, :SPACESTATION_002, nil)
    JR.put(this, :BALACTIC_BACKGROUND_H_01_VH, nil)
    JR.put(this, :PLAYER_18_25_SPACE_SHIPS_46, nil)
    JR.put(this, :LASER, nil)
    JR.put(this, :BOMB, nil)
    JR.put(this, :A18_25_SPACE_SHIPS_05, nil)
    JR.put(this, :A18_25_SPACE_SHIPS_29, nil)
    JR.put(this, :A18_25_SPACE_SHIPS_44, nil)
    JR.put(this, :resourceStringArray, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        JR.rput(this, :BLANK, "blank.png")
        JR.rput(this, :BASE, "base.png")
        JR.rput(this, :LEFT, "left.png")
        JR.rput(this, :RIGHT, "right.png")
        JR.rput(this, :FIRE, "fire.png")
        JR.rput(this, :BG_2, "bg_2.png")
        JR.rput(this, :SPACESTATION_002, "spacestation_002.png")
        JR.rput(this, :BALACTIC_BACKGROUND_H_01_VH, "balactic_background_h_01_vh.png")
        JR.rput(this, :PLAYER_18_25_SPACE_SHIPS_46, "player_18_25_space_ships_46.png")
        JR.rput(this, :LASER, "laser.png")
        JR.rput(this, :BOMB, "bomb.png")
        JR.rput(this, :A18_25_SPACE_SHIPS_05, "a18_25_space_ships_05.png")
        JR.rput(this, :A18_25_SPACE_SHIPS_29, "a18_25_space_ships_29.png")
        JR.rput(this, :A18_25_SPACE_SHIPS_44, "a18_25_space_ships_44.png")
        JR.rput(this, :resourceStringArray, JR.afrom([JR.get(this, :BLANK), JR.get(this, :BASE), JR.get(this, :LEFT), JR.get(this, :RIGHT), JR.get(this, :FIRE), JR.get(this, :BG_2), JR.get(this, :SPACESTATION_002), JR.get(this, :BALACTIC_BACKGROUND_H_01_VH), JR.get(this, :PLAYER_18_25_SPACE_SHIPS_46), JR.get(this, :LASER), JR.get(this, :BOMB), JR.get(this, :A18_25_SPACE_SHIPS_05), JR.get(this, :A18_25_SPACE_SHIPS_29), JR.get(this, :A18_25_SPACE_SHIPS_44)]))
    nil
  end

  def jinit(this) do
    JObject.jinit(this)
    jinitfields(this)
  end

  def jnew() do
    this = JR.alloc(__MODULE__)
    jinit(this)
    this
  end


  def jm_getInstance() do
    JR.class_init(__MODULE__)
    GDResources.jstatic_instance()
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
