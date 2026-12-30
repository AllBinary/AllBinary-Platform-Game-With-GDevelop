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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameLevelBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
# package org.allbinary.game.level

defmodule GDGamePhase1LevelBuilder do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [LayerInterfaceVisitor]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: AllBinaryLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :COLORS, nil)
    JR.put(this, :gdResources, nil)
    JR.put(this, :layerManager, nil)
    JR.put(this, :generatedWidth, 0)
    JR.put(this, :generatedHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :COLORS, JR.afrom([JR.get(BasicColorFactory.jm_getInstance(), :RED), JR.get(BasicColorFactory.jm_getInstance(), :GREEN)]))
        JR.rput(this, :gdResources, GDResources.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_layerManager) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerManager)
    this
  end

  def jinit(this, p_layerManager) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :layerManager, p_layerManager)
    end)
  end


  def jm_init(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_scale = JR.get(GD0LayoutUtil.jm_getInstance(), :scale)
        l_scaleLayout = 1
        l_scaleTouchButtons = 1.0
        l_layerInterfaceFactory = LayerInterfaceFactory.jm_getInstance()
        JR.call(l_layerInterfaceFactory, :jm_init, [])
        JR.rput(TempMovementBehaviorFactory.jm_getInstance(), :movementBehavior, TempNoMapMovementBehavior.jm_getInstance())
        l_artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jm_getInstance()
        JR.call(l_artificialIntelligenceInterfaceFactoryInterfaceFactory, :jm_clear, [])
    end)
  end


  def jm_build(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_visit(this, p_layerInterface) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(p_layerInterface, :jm_setVisible, [true])
        JR.call(JR.get(this, :layerManager), :jm_append, [p_layerInterface])
    end)
  end
end


</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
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
# package org.allbinary.game.level

defmodule GDGameTitleLevelBuilder do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jinterfaces(), do: [LayerInterfaceVisitor]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_visit), do: AllBinaryLayer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :commonStrings, nil)
    JR.put(this, :commonSeps, nil)
    JR.put(this, :COLORS, nil)
    JR.put(this, :gdResources, nil)
    JR.put(this, :layerManager, nil)
    JR.put(this, :generatedWidth, 0)
    JR.put(this, :generatedHeight, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :commonStrings, CommonStrings.jm_getInstance())
        JR.rput(this, :commonSeps, CommonSeps.jm_getInstance())
        JR.rput(this, :COLORS, JR.afrom([JR.get(BasicColorFactory.jm_getInstance(), :RED), JR.get(BasicColorFactory.jm_getInstance(), :GREEN)]))
        JR.rput(this, :gdResources, GDResources.jm_getInstance())
        
        
        
    nil
  end


  def jnew(p_layerManager) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_layerManager)
    this
  end

  def jinit(this, p_layerManager) do
    JR.method(fn -&gt;
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :layerManager, p_layerManager)
    end)
  end


  def jm_init(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        l_scale = JR.get(GD1LayoutUtil.jm_getInstance(), :scale)
        l_scaleLayout = 1
        l_scaleTouchButtons = JR.call(GDConfig.jm_getInstance(), :jm_getGameScale, [1.0, 1.0, 1.0])
        l_layerInterfaceFactory = LayerInterfaceFactory.jm_getInstance()
        JR.call(l_layerInterfaceFactory, :jm_init, [])
        JR.rput(TempMovementBehaviorFactory.jm_getInstance(), :movementBehavior, TempNoMapMovementBehavior.jm_getInstance())
        l_artificialIntelligenceInterfaceFactoryInterfaceFactory = ArtificialIntelligenceInterfaceFactoryInterfaceFactory.jm_getInstance()
        JR.call(l_artificialIntelligenceInterfaceFactoryInterfaceFactory, :jm_clear, [])
    end)
  end


  def jm_build(this) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(this, :jm_init, [])
    end)
  end


  def jm_visit(this, p_layerInterface) do
    JR.method(fn -&gt;
      _ = this
      _ = nil
        JR.call(p_layerInterface, :jm_setVisible, [true])
        JR.call(JR.get(this, :layerManager), :jm_append, [p_layerInterface])
    end)
  end
end


</xsl:text>
</xsl:template>
</xsl:stylesheet>
