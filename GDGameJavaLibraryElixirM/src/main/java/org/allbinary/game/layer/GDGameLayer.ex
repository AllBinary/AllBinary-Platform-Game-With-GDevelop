#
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
# package org.allbinary.game.layer

defmodule GDGameLayer do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: MultiPlayerGameLayer
  def jstatic_method?(:jm_rectangleCoordinate, 2), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_pathContact), do: GDGameLayer
  def jparam_type(:jm_configureTextBackdrop), do: String
  def jparam_type(:jm_setGDObject), do: GDObject
  def jparam_type(:jm_set), do: GL
  def jparam_type(:jm_resetFrameTime), do: IndexedAnimation
  def jparam_type(:jm_isDestination), do: GDGameLayer
  def jparam_type(:jm_paint), do: Graphics
  def jparam_type(:jm_paintThreed), do: Graphics
  def jparam_type(:jm_paintPoints), do: Graphics
  def jparam_type(:jm_paintDebug), do: Graphics
  def jparam_type(:jm_setBasicColor), do: BasicColor
  def jparam_type(:jm_setBackgroundBasicColor), do: BasicColor
  def jparam_type(:jm_toStringAppend), do: StringMaker
  def jparam_type(_), do: nil

def jstatic_HACK_ANIMATION_NAME(), do: "ttack"
  def jstatic_set_HACK_ANIMATION_NAME(value), do: JR.static_put(__MODULE__, :HACK_ANIMATION_NAME, value)
def jstatic_NO_TILE_SURFACES(), do: JR.static_get(__MODULE__, :NO_TILE_SURFACES, fn -> nil end)
  def jstatic_set_NO_TILE_SURFACES(value), do: JR.static_put(__MODULE__, :NO_TILE_SURFACES, value)
def jstatic_NO_WORLD_IMAGE(), do: JR.static_get(__MODULE__, :NO_WORLD_IMAGE, fn -> nil end)
  def jstatic_set_NO_WORLD_IMAGE(value), do: JR.static_put(__MODULE__, :NO_WORLD_IMAGE, value)
def jstatic_SHARED_FRAME_FACTORY(), do: JR.static_get(__MODULE__, :SHARED_FRAME_FACTORY, fn -> nil end)
  def jstatic_set_SHARED_FRAME_FACTORY(value), do: JR.static_put(__MODULE__, :SHARED_FRAME_FACTORY, value)
def jstatic_NO_EMITTERS(), do: JR.static_get(__MODULE__, :NO_EMITTERS, fn -> nil end)
  def jstatic_set_NO_EMITTERS(value), do: JR.static_put(__MODULE__, :NO_EMITTERS, value)
def jstatic_MAX_ANDROID_SPRITE_EDGE(), do: 2048
  def jstatic_set_MAX_ANDROID_SPRITE_EDGE(value), do: JR.static_put(__MODULE__, :MAX_ANDROID_SPRITE_EDGE, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_TILE_SURFACES, fn -> jstatic_set_NO_TILE_SURFACES(JR.anew(0, 0, "I")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_WORLD_IMAGE, fn -> jstatic_set_NO_WORLD_IMAGE(JR.anew(0, nil)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :SHARED_FRAME_FACTORY, fn -> jstatic_set_SHARED_FRAME_FACTORY(JR.afrom([NullRotationAnimationFactory.jm_getFactoryInstance()])) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_EMITTERS, fn -> jstatic_set_NO_EMITTERS(JR.anew(0, nil)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :stringUtil, nil)
    JR.put(this, :frameUtil, nil)
    JR.put(this, :scaleFactorFactory, nil)
    JR.put(this, :SCALE_FACTOR, 0)
    JR.put(this, :SCALE_FACTOR2, 0)
    JR.put(this, :quarterWidth, 0)
    JR.put(this, :quarterHeight, 0)
    JR.put(this, :combatBaseBehaviorP, nil)
    JR.put(this, :initIndexedAnimationInterfaceArrayP, nil)
    JR.put(this, :indexedAnimationInterfaceArrayP, nil)
    JR.put(this, :resetAnimationBehavior, nil)
    JR.put(this, :velocityInterface, nil)
    JR.put(this, :realX, 0)
    JR.put(this, :realY, 0)
    JR.put(this, :dimensionalBehavior, nil)
    JR.put(this, :gameLayerList, nil)
    JR.put(this, :gameLayerDestroyedList, nil)
    JR.put(this, :behaviorList, nil)
    JR.put(this, :rectangleArrayOfArrays, nil)
    JR.put(this, :linkedGDGameLayerList, nil)
    JR.put(this, :tileSurfaces, nil)
    JR.put(this, :spriteMask, nil)
    JR.put(this, :maskSource, false)
    JR.put(this, :assignment, 0)
    JR.put(this, :maskAssignment, 0)
    JR.put(this, :bitmapText, nil)
    JR.put(this, :rectanglePath, nil)
    JR.put(this, :strokeSurface, nil)
    JR.put(this, :abilities, nil)
    JR.put(this, :score, 0.0)
    JR.put(this, :viewControl, nil)
    JR.put(this, :field, nil)
    JR.put(this, :fieldMask, nil)
    JR.put(this, :barMaximum, 0)
    JR.put(this, :barValue, 0.0)
    JR.put(this, :scrollView, nil)
    JR.put(this, :buttonEffect, nil)
    JR.put(this, :styledText, nil)
    JR.put(this, :pathOverlay, nil)
    JR.put(this, :emitters, nil)
    JR.put(this, :tiledImage, false)
    JR.put(this, :mirrored, false)
    JR.put(this, :unitWidth, 0)
    JR.put(this, :fullWidth, 0)
    JR.put(this, :panelMargins, nil)
    JR.put(this, :panelTiled, false)
    JR.put(this, :textureOffsetX, 0.0)
    JR.put(this, :textureOffsetY, 0.0)
    JR.put(this, :worldImage, nil)
    JR.put(this, :recolorizer, nil)
    JR.put(this, :skeleton, nil)
    JR.put(this, :tiledScene, nil)
    JR.put(this, :grid, nil)
    JR.put(this, :pathFrame, false)
    JR.put(this, :pathOriginX, 0.0)
    JR.put(this, :pathOriginY, 0.0)
    JR.put(this, :hasPathBox, false)
    JR.put(this, :pathLeft, 0.0)
    JR.put(this, :pathTop, 0.0)
    JR.put(this, :pathRight, 0.0)
    JR.put(this, :pathBottom, 0.0)
    JR.put(this, :sliderAngle, 0)
    JR.put(this, :viewOriginX, 0)
    JR.put(this, :renderView, nil)
    JR.put(this, :lightMap, nil)
    JR.put(this, :selector, nil)
    JR.put(this, :minimap, nil)
    JR.put(this, :chatBubble, nil)
    JR.put(this, :viewOriginY, 0)
    JR.put(this, :viewZoom, 0.0)
    JR.put(this, :spriteRasterWidth, 0)
    JR.put(this, :spriteRasterHeight, 0)
    JR.put(this, :projectWidth, false)
    JR.put(this, :titleMenu, nil)
    JR.put(this, :upgradePicker, nil)
    JR.put(this, :gamepadTester, nil)
    JR.put(this, :weaponHud, nil)
    JR.put(this, :characterSelector, nil)
    JR.put(this, :questPanel, nil)
    JR.put(this, :gameOverDialog, nil)
    JR.put(this, :dialogueBox, nil)
    JR.put(this, :transition, nil)
    JR.put(this, :dialog, nil)
    JR.put(this, :shop, nil)
    JR.put(this, :floatingLabel, nil)
    JR.put(this, :sceneLayerVisible, false)
    JR.put(this, :gdObject, nil)
    JR.put(this, :primitiveDrawing, nil)
    JR.put(this, :scalableProcessor, nil)
    JR.put(this, :moveProcessor, nil)
    JR.put(this, :processor, nil)
    JR.put(this, :velocityBehavior, nil)
    JR.put(this, :centeredTextBox, false)
    JR.put(this, :textChangeListener, nil)
    JR.put(this, :placementX, 0)
    JR.put(this, :placementY, 0)
    JR.put(this, :hasPlacement, false)
    JR.put(this, :timedAnimation, 0)
    JR.put(this, :animationPaused, false)
    JR.put(this, :pausedFrame, 0)
    JR.put(this, :singleFrameElapsed, 0)
    JR.put(this, :singleFrameDuration, 0)
    JR.put(this, :textEntryActive, false)
    JR.put(this, :textEntryValue, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :stringUtil, StringUtil.jm_getInstance())
        JR.rput(this, :frameUtil, FrameUtil.jm_getInstance())
        JR.rput(this, :scaleFactorFactory, ScaleFactorFactory.jm_getInstance())
        JR.put(this, :SCALE_FACTOR, JR.get(JR.get(this, :scaleFactorFactory), :DEFAULT_SCALE_FACTOR))
        JR.put(this, :SCALE_FACTOR2, JR.int32(JR.get(this, :SCALE_FACTOR) * 2))
        JR.put(this, :quarterWidth, ((Bitwise.bsr(JR.call(this, :jm_getHalfWidth, []), 1)) - 1))
        JR.put(this, :quarterHeight, ((Bitwise.bsr(JR.call(this, :jm_getHalfHeight, []), 1)) - 1))
        
        
        JR.rput(this, :indexedAnimationInterfaceArrayP, NullIndexedAnimationFactory.jstatic_NULL_INDEXED_ANIMATION_ARRAY())
        
        
        
        
        
        
        
        
        
        JR.rput(this, :linkedGDGameLayerList, BasicArrayListD.jnew())
        JR.rput(this, :tileSurfaces, GDGameLayer.jstatic_NO_TILE_SURFACES())
        JR.rput(this, :spriteMask, this)
        
        
        
        JR.rput(this, :bitmapText, GDBitmapText.jstatic_EMPTY())
        JR.rput(this, :rectanglePath, GDRectanglePath.jstatic_EMPTY())
        JR.rput(this, :strokeSurface, GDStrokeSurface.jstatic_EMPTY())
        JR.rput(this, :abilities, GDAbilityBar.jstatic_EMPTY())
        
        JR.rput(this, :viewControl, GDViewControl.jstatic_EMPTY())
        JR.rput(this, :field, GDMarchingField.jstatic_EMPTY())
        JR.rput(this, :fieldMask, GDMarchingField.jstatic_EMPTY())
        
        
        JR.rput(this, :scrollView, GDScrollView.jstatic_EMPTY())
        JR.rput(this, :buttonEffect, GDButtonEffect.jstatic_EMPTY())
        JR.rput(this, :styledText, GDRichText.jstatic_NONE())
        JR.rput(this, :pathOverlay, GDPathMotion.jstatic_EMPTY())
        JR.rput(this, :emitters, GDGameLayer.jstatic_NO_EMITTERS())
        
        
        
        
        JR.rput(this, :panelMargins, JR.anew(0, 0, "I"))
        
        
        
        JR.rput(this, :worldImage, GDGameLayer.jstatic_NO_WORLD_IMAGE())
        JR.rput(this, :recolorizer, GDRecolorizer.jstatic_EMPTY())
        JR.rput(this, :skeleton, GDSkeletalSprite.jstatic_EMPTY())
        JR.rput(this, :tiledScene, GDTiledScene.jstatic_EMPTY())
        JR.rput(this, :grid, GDMutableGrid.jstatic_EMPTY())
        
        
        
        
        
        
        
        
        
        
        JR.rput(this, :renderView, GDRenderView.jstatic_EMPTY())
        JR.rput(this, :lightMap, GDLightMap.jstatic_NONE())
        JR.rput(this, :selector, GDLevelSelector.jstatic_NONE())
        JR.rput(this, :minimap, GDMinimap.jstatic_NONE())
        JR.rput(this, :chatBubble, GDChatBubble.jstatic_NONE())
        
        JR.put(this, :viewZoom, 1.0)
        
        
        
        JR.rput(this, :titleMenu, GDTitleMenu.jstatic_EMPTY())
        JR.rput(this, :upgradePicker, GDUpgradePicker.jstatic_EMPTY())
        JR.rput(this, :gamepadTester, GDGamepadTester.jstatic_NONE())
        JR.rput(this, :weaponHud, GDWeaponHud.jstatic_EMPTY())
        JR.rput(this, :characterSelector, GDCharacterSelector.jstatic_EMPTY())
        JR.rput(this, :questPanel, Panel.jstatic_EMPTY())
        JR.rput(this, :gameOverDialog, GDGameOverDialog.jstatic_EMPTY())
        JR.rput(this, :dialogueBox, GDDialogueBox.jstatic_EMPTY())
        JR.rput(this, :transition, GDFlashTransition.jstatic_NONE())
        JR.rput(this, :dialog, GDSettingsDialog.jstatic_EMPTY())
        JR.rput(this, :shop, GDShopDialog.jstatic_EMPTY())
        JR.rput(this, :floatingLabel, "")
        JR.put(this, :sceneLayerVisible, true)
        
        
        JR.rput(this, :scalableProcessor, ScalableBaseProcessor.jm_getInstance())
        JR.rput(this, :moveProcessor, MoveProcessor.jnew(this, this))
        JR.rput(this, :processor, JR.get(this, :moveProcessor))
        JR.rput(this, :velocityBehavior, DragVelocityBehavior.jstatic_instance())
        
        JR.rput(this, :textChangeListener, GDTextChangeListener.jnew(this, this))
        
        
        
        JR.put(this, :timedAnimation, -1)
        
        
        
        
        
        JR.rput(this, :textEntryValue, "")
    nil
  end


  def jm_clipToSprite(this, p_source, p_anchorX, p_anchorY) when is_number(p_anchorX) and is_number(p_anchorY) do
    p_anchorX = p_anchorX * 1.0
    p_anchorY = p_anchorY * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_source == this) do
            throw({:jreturn, nil})
        end
        JR.rput(this, :spriteMask, p_source)
        JR.put(this, :maskAssignment, JR.get(p_source, :assignment))
        JR.rput(p_source, :maskSource, true)
        JR.put(JR.get(p_source, :gdObject), :maskAnchorX, p_anchorX)
        JR.put(JR.get(p_source, :gdObject), :maskAnchorY, p_anchorY)
    end)
  end

  def jm_clipToSprite(this, a1, a2, a3), do: JR.scall(MultiPlayerGameLayer, :jm_clipToSprite, [this, a1, a2, a3])


  def jm_initPathDrawing(this, p_absolute, p_fill, p_outline, p_thickness) when is_boolean(p_absolute) and is_integer(p_fill) and is_integer(p_outline) and is_integer(p_thickness) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_initPathDrawing, [p_absolute, p_fill, p_outline, p_thickness, true])
    end)
  end

  def jm_initPathDrawing(this, a1, a2, a3, a4), do: JR.scall(MultiPlayerGameLayer, :jm_initPathDrawing, [this, a1, a2, a3, a4])


  def jm_initPathDrawing(this, p_absolute, p_fill, p_outline, p_thickness, p_clearBetweenFrames) when is_boolean(p_absolute) and is_integer(p_fill) and is_integer(p_outline) and is_integer(p_thickness) and is_boolean(p_clearBetweenFrames) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_drawing = GDPrimitiveDrawing.jnew()
        JR.put(l_drawing, :clearBetweenFrames, p_clearBetweenFrames)
        JR.put(l_drawing, :absolute, p_absolute)
        JR.call(l_drawing, :jm_color, [true, p_fill])
        JR.call(l_drawing, :jm_color, [false, p_outline])
        JR.put(l_drawing, :outlineSize, p_thickness)
        JR.rput(this, :primitiveDrawing, l_drawing)
    end)
  end

  def jm_initPathDrawing(this, a1, a2, a3, a4, a5), do: JR.scall(MultiPlayerGameLayer, :jm_initPathDrawing, [this, a1, a2, a3, a4, a5])


  def jm_initRectanglePath(this, p_width, p_height, p_horizontal, p_vertical, p_clockwise, p_corner, p_easing) when is_number(p_width) and is_number(p_height) and is_number(p_horizontal) and is_number(p_vertical) and is_boolean(p_clockwise) and (is_binary(p_corner) or is_nil(p_corner)) and (is_binary(p_easing) or is_nil(p_easing)) do
    p_width = p_width * 1.0
    p_height = p_height * 1.0
    p_horizontal = p_horizontal * 1.0
    p_vertical = p_vertical * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :rectanglePath, GDRectanglePath.jnew(this, p_width, p_height, p_horizontal, p_vertical, p_clockwise, p_corner, p_easing))
    end)
  end

  def jm_initRectanglePath(this, a1, a2, a3, a4, a5, a6, a7), do: JR.scall(MultiPlayerGameLayer, :jm_initRectanglePath, [this, a1, a2, a3, a4, a5, a6, a7])


  def jm_rectangleCoordinate(p_owners, p_property) when (is_binary(p_property) or is_nil(p_property)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (JR.call(p_owners, :jm_size, []) == 0) do
            throw({:jreturn, 0})
        end
        l_owner = JR.call(p_owners, :jm_get, [0])
        throw({:jreturn, JR.int32(JR.jround(JR.call(JR.get(l_owner, :rectanglePath), :jm_value, [p_property])))})
    end)
  end

  def jm_rectangleCoordinate(a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_rectangleCoordinate, [a1, a2])


  def jm_initAbilityBar(this, p_atlas, p_names, p_width, p_height, p_x, p_y, p_size, p_spacing, p_vertical, p_keys) when (is_binary(p_atlas) or is_nil(p_atlas)) and (is_binary(p_names) or is_nil(p_names)) and is_integer(p_width) and is_integer(p_height) and is_integer(p_x) and is_integer(p_y) and is_integer(p_size) and is_integer(p_spacing) and is_boolean(p_vertical) and is_boolean(p_keys) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :abilities, GDAbilityBar.jnew(p_atlas, p_names, p_width, p_height, p_x, p_y, p_size, p_spacing, p_vertical, p_keys))
        JR.call(JR.get(this, :gdObject), :jm_updateSize, [p_width, p_height])
        JR.call(this, :jm_setWidth, [p_width])
        JR.call(this, :jm_setHeight, [p_height])
    end)
  end

  def jm_initAbilityBar(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10), do: JR.scall(MultiPlayerGameLayer, :jm_initAbilityBar, [this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10])


  def jm_control(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :viewControl) == GDViewControl.jstatic_EMPTY()) do
            JR.rput(this, :viewControl, GDViewControl.jnew())
        end
        throw({:jreturn, JR.get(this, :viewControl)})
    end)
  end


  def jm_initField(this, p_width, p_height, p_cellWidth, p_cellHeight) when is_integer(p_width) and is_integer(p_height) and is_integer(p_cellWidth) and is_integer(p_cellHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :field, GDMarchingField.jnew(p_width, p_height, p_cellWidth, p_cellHeight))
    end)
  end

  def jm_initField(this, a1, a2, a3, a4), do: JR.scall(MultiPlayerGameLayer, :jm_initField, [this, a1, a2, a3, a4])


  def jm_initResourceBar(this, p_maximum, p_value) when is_integer(p_maximum) and is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :barMaximum, p_maximum)
        JR.call(this, :jm_setBarValue, [p_value])
    end)
  end

  def jm_initResourceBar(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_initResourceBar, [this, a1, a2])


  def jm_barValue(this) do
    _ = this
    JR.get(this, :barValue)
  end


  def jm_setBarValue(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :barValue, max(0, min(p_value, JR.get(this, :barMaximum))))
        l_frame = JR.int32(JR.jround(JR.get(this, :barValue)))
        if JR.call(JR.get(this, :gdObject), :jm_setAnimationByIndex, [l_frame]) do
            JR.call(this, :jm_resetAnimation, [])
        end
    end)
  end

  def jm_setBarValue(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setBarValue, [this, a1])


  def jm_score(this) do
    _ = this
    JR.get(this, :score)
  end


  def jm_setScore(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :score, p_value)
        JR.call(JR.get(this, :bitmapText), :jm_setText, ["@" <> JR.str(((if (p_value == (JR.d2l(p_value) * 1.0)), do: JR.str(JR.d2l(p_value)), else: JR.str(p_value))))])
    end)
  end

  def jm_setScore(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setScore, [this, a1])


  def jm_initScore(this, p_asset, p_metrics, p_width, p_height, p_rgb, p_value) when (is_binary(p_asset) or is_nil(p_asset)) and (is_binary(p_metrics) or is_nil(p_metrics)) and is_integer(p_width) and is_integer(p_height) and is_integer(p_rgb) and is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_initBitmapText, [p_asset, p_metrics, 1.0, 0, JR.int32(0xffffff), ""])
        JR.call(JR.get(this, :bitmapText), :jm_colorGlyphs, ["0123456789-.", p_rgb])
        JR.call(JR.get(this, :gdObject), :jm_updateSize, [p_width, p_height])
        JR.call(this, :jm_setWidth, [p_width])
        JR.call(this, :jm_setHeight, [p_height])
        JR.call(this, :jm_setScore, [p_value])
    end)
  end

  def jm_initScore(this, a1, a2, a3, a4, a5, a6), do: JR.scall(MultiPlayerGameLayer, :jm_initScore, [this, a1, a2, a3, a4, a5, a6])


  def jm_initScrollView(this, p_asset, p_width, p_height, p_track, p_thumb) when (is_binary(p_asset) or is_nil(p_asset)) and is_integer(p_width) and is_integer(p_height) and is_integer(p_track) and is_integer(p_thumb) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :scrollView, GDScrollView.jnew(p_asset, p_width, p_height, p_track, p_thumb))
        JR.call(JR.get(this, :gdObject), :jm_updateSize, [p_width, p_height])
        JR.call(this, :jm_setWidth, [p_width])
        JR.call(this, :jm_setHeight, [p_height])
    end)
  end

  def jm_initScrollView(this, a1, a2, a3, a4, a5), do: JR.scall(MultiPlayerGameLayer, :jm_initScrollView, [this, a1, a2, a3, a4, a5])


  def jm_textStyle(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :styledText) == GDRichText.jstatic_NONE()) do
            JR.rput(this, :styledText, GDRichText.jnew())
        end
        throw({:jreturn, JR.get(this, :styledText)})
    end)
  end


  def jm_setTextGeometry(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gdObject), :jm_updateSize, [p_width, p_height])
        JR.call(this, :jm_setWidth, [p_width])
        JR.call(this, :jm_setHeight, [p_height])
    end)
  end

  def jm_setTextGeometry(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_setTextGeometry, [this, a1, a2])


  def jm_initBitmapText(this, p_image, p_metrics, p_scale, p_wrap, p_tint, p_initial) when (is_binary(p_image) or is_nil(p_image)) and (is_binary(p_metrics) or is_nil(p_metrics)) and is_number(p_scale) and is_integer(p_wrap) and is_integer(p_tint) and (is_binary(p_initial) or is_nil(p_initial)) do
    p_scale = p_scale * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :bitmapText) == GDBitmapText.jstatic_EMPTY()) do
            JR.rput(this, :bitmapText, GDBitmapText.jnew(p_image, p_metrics, p_scale, p_wrap, p_tint, p_initial))
        end
    end)
  end

  def jm_initBitmapText(this, a1, a2, a3, a4, a5, a6), do: JR.scall(MultiPlayerGameLayer, :jm_initBitmapText, [this, a1, a2, a3, a4, a5, a6])


  def jm_reflect(this, p_source, p_x, p_y, p_opacity) when is_integer(p_x) and is_integer(p_y) and is_integer(p_opacity) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :mirrored, true)
        l_original = JR.get(p_source, :gdObject)
        JR.put(JR.get(this, :gdObject), :zOrder, JR.int32(JR.get(l_original, :zOrder) - 1))
        JR.call(this, :jm_setPosition, [p_x, p_y, JR.get(JR.get(this, :gdObject), :zOrder)])
        JR.rput(JR.get(this, :gdObject), :opacity, max(0, min(255, p_opacity)))
        JR.rput(JR.get(this, :gdObject), :scaleX, JR.get(l_original, :scaleX))
        if (JR.get(l_original, :animation) < JR.alength(JR.get(this, :initIndexedAnimationInterfaceArrayP))) do
            JR.put(JR.get(this, :gdObject), :animation, JR.get(l_original, :animation))
            JR.call(JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), JR.get(l_original, :animation)), :jm_setFrame, [JR.call(JR.aget(JR.get(p_source, :initIndexedAnimationInterfaceArrayP), JR.get(l_original, :animation)), :jm_getFrame, [])])
        end
        JR.call(JR.get(this, :gdObject), :jm_setAngle, [JR.int16(JR.int32(-JR.call(l_original, :jm_Angle, []))), this])
        JR.call(this, :jm_updateGDObject, [0])
    end)
  end

  def jm_reflect(this, a1, a2, a3, a4), do: JR.scall(MultiPlayerGameLayer, :jm_reflect, [this, a1, a2, a3, a4])


  def jm_configureUnits(this, p_unitWidth, p_width, p_height) when is_integer(p_unitWidth) and is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :unitWidth) == 0) do
            JR.put(this, :unitWidth, p_unitWidth)
            JR.put(this, :fullWidth, p_width)
            JR.call(JR.get(this, :gdObject), :jm_updateSize, [p_width, p_height])
        end
    end)
  end

  def jm_configureUnits(this, a1, a2, a3), do: JR.scall(MultiPlayerGameLayer, :jm_configureUnits, [this, a1, a2, a3])


  def jm_setUnits(this, p_value) when is_number(p_value) do
    p_value = p_value * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :unitWidth) > 0) do
            JR.call(JR.get(this, :gdObject), :jm_updateSize, [JR.int32(max(0, min(JR.get(this, :fullWidth), (p_value * (JR.get(this, :unitWidth) * 1.0))))), JR.get(JR.get(this, :gdObject), :height)])
        end
    end)
  end

  def jm_setUnits(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setUnits, [this, a1])


  def jm_configurePanel(this, p_left, p_top, p_right, p_bottom, p_tiled) when is_integer(p_left) and is_integer(p_top) and is_integer(p_right) and is_integer(p_bottom) and is_boolean(p_tiled) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.alength(JR.get(this, :panelMargins)) == 0) do
            JR.rput(this, :panelMargins, JR.afrom([p_left, p_top, p_right, p_bottom]))
            JR.put(this, :panelTiled, p_tiled)
        end
    end)
  end

  def jm_configurePanel(this, a1, a2, a3, a4, a5), do: JR.scall(MultiPlayerGameLayer, :jm_configurePanel, [this, a1, a2, a3, a4, a5])


  def jm_initGrid(this, p_image, p_atlas, p_columns, p_rows, p_size, p_cells, p_solid) when (is_binary(p_image) or is_nil(p_image)) and (is_binary(p_atlas) or is_nil(p_atlas)) and is_integer(p_columns) and is_integer(p_rows) and is_integer(p_size) and (is_binary(p_cells) or is_nil(p_cells)) and (is_binary(p_solid) or is_nil(p_solid)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :worldImage, JR.afrom([GDWorldImage.jnew(p_image)]))
        JR.rput(this, :grid, GDMutableGrid.jnew(this, p_atlas, p_columns, p_rows, p_size, p_cells, p_solid))
    end)
  end

  def jm_initGrid(this, a1, a2, a3, a4, a5, a6, a7), do: JR.scall(MultiPlayerGameLayer, :jm_initGrid, [this, a1, a2, a3, a4, a5, a6, a7])


  def jm_initTiledScene(this, p_image, p_map, p_mode, p_index, p_fps, p_speed) when (is_binary(p_image) or is_nil(p_image)) and (is_binary(p_map) or is_nil(p_map)) and (is_binary(p_mode) or is_nil(p_mode)) and is_integer(p_index) and is_number(p_fps) and is_number(p_speed) do
    p_fps = p_fps * 1.0
    p_speed = p_speed * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :worldImage, JR.afrom([GDWorldImage.jnew(p_image)]))
        JR.rput(this, :tiledScene, GDTiledScene.jnew(p_map, p_mode, p_index, p_fps, p_speed))
    end)
  end

  def jm_initTiledScene(this, a1, a2, a3, a4, a5, a6), do: JR.scall(MultiPlayerGameLayer, :jm_initTiledScene, [this, a1, a2, a3, a4, a5, a6])


  def jm_pathBox(this, p_x1, p_y1, p_x2, p_y2) when is_integer(p_x1) and is_integer(p_y1) and is_integer(p_x2) and is_integer(p_y2) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_sx = JR.jabs(JR.get(JR.get(this, :gdObject), :scaleX))
        l_sy = JR.jabs(JR.get(JR.get(this, :gdObject), :scaleY))
        JR.put(this, :pathLeft, (((min(p_x1, p_x2) - JR.get(this, :pathOriginX))) * l_sx))
        JR.put(this, :pathTop, (((min(p_y1, p_y2) - JR.get(this, :pathOriginY))) * l_sy))
        JR.put(this, :pathRight, (((max(p_x1, p_x2) - JR.get(this, :pathOriginX))) * l_sx))
        JR.put(this, :pathBottom, (((max(p_y1, p_y2) - JR.get(this, :pathOriginY))) * l_sy))
        JR.put(this, :hasPathBox, true)
    end)
  end

  def jm_pathBox(this, a1, a2, a3, a4), do: JR.scall(MultiPlayerGameLayer, :jm_pathBox, [this, a1, a2, a3, a4])


  def jm_hasPathBox(this) do
    _ = this
    (JR.get(this, :hasPathBox) && (JR.int32(JR.call(JR.get(this, :gdObject), :jm_Angle, [])) == 0))
  end


  def jm_pathContact(this, p_other) do
    _ = this
    ((((JR.add(JR.call(this, :jm_getXP, []), JR.get(this, :pathRight)) >= JR.add(JR.call(p_other, :jm_getXP, []), JR.get(p_other, :pathLeft))) && (JR.add(JR.call(p_other, :jm_getXP, []), JR.get(p_other, :pathRight)) >= JR.add(JR.call(this, :jm_getXP, []), JR.get(this, :pathLeft)))) && (JR.add(JR.call(this, :jm_getYP, []), JR.get(this, :pathBottom)) >= JR.add(JR.call(p_other, :jm_getYP, []), JR.get(p_other, :pathTop)))) && (JR.add(JR.call(p_other, :jm_getYP, []), JR.get(p_other, :pathBottom)) >= JR.add(JR.call(this, :jm_getYP, []), JR.get(this, :pathTop))))
  end


  def jm_hasPathOrigin(this) do
    _ = this
    (JR.get(this, :pathFrame) && (((JR.get(this, :pathOriginX) != 0.0) || (JR.get(this, :pathOriginY) != 0.0))))
  end


  def jm_spriteOriginX(this) do
    _ = this
    JR.int32(JR.jround((JR.get(this, :pathOriginX) * JR.jabs(JR.get(JR.get(this, :gdObject), :scaleX)))))
  end


  def jm_spriteOriginY(this) do
    _ = this
    JR.int32(JR.jround((JR.get(this, :pathOriginY) * JR.jabs(JR.get(JR.get(this, :gdObject), :scaleY)))))
  end


  def jm_pathContains(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_sx = JR.jabs(JR.get(JR.get(this, :gdObject), :scaleX))
        l_sy = JR.jabs(JR.get(JR.get(this, :gdObject), :scaleY))
        l_dx = JR.add((p_x - JR.call(this, :jm_getXP, [])), (JR.get(this, :pathOriginX) * l_sx))
        l_dy = JR.add((p_y - JR.call(this, :jm_getYP, [])), (JR.get(this, :pathOriginY) * l_sy))
        throw({:jreturn, ((((l_dx >= 0.0) && (l_dx < (JR.get(JR.get(this, :gdObject), :width) * l_sx))) && (l_dy >= 0.0)) && (l_dy < (JR.get(JR.get(this, :gdObject), :height) * l_sy)))})
    end)
  end

  def jm_pathContains(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_pathContains, [this, a1, a2])


  def jm_pathFrame(this, p_frame, p_originX, p_originY) when is_number(p_originX) and is_number(p_originY) do
    p_originX = p_originX * 1.0
    p_originY = p_originY * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :hasPathBox, false)
        JR.rput(this, :worldImage, p_frame)
        JR.put(this, :pathFrame, true)
        JR.put(this, :pathOriginX, p_originX)
        JR.put(this, :pathOriginY, p_originY)
    end)
  end

  def jm_pathFrame(this, a1, a2, a3), do: JR.scall(MultiPlayerGameLayer, :jm_pathFrame, [this, a1, a2, a3])


  def jm_setSliderAngle(this, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :sliderAngle, (if JR.call(GDCameraProjection.jm_getInstance(), :jm_supportsSliderRotation, []), do: p_angle, else: 0))
    end)
  end

  def jm_setSliderAngle(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setSliderAngle, [this, a1])


  def jm_sliderCoordinate(this, p_x, p_y, p_horizontal) when is_integer(p_x) and is_integer(p_y) and is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :sliderAngle) == 0) do
            throw({:jreturn, (if p_horizontal, do: p_x, else: p_y)})
        end
        l_centerX = ((JR.add(JR.call(this, :jm_getXP, []), JR.call(this, :jm_getX2, []))) * 0.5)
        l_centerY = ((JR.add(JR.call(this, :jm_getYP, []), JR.call(this, :jm_getY2, []))) * 0.5)
        l_angle = ((JR.get(this, :sliderAngle)) * (:math.pi() / 180.0))
        l_dx = ((p_x * 1.0) - l_centerX)
        l_dy = ((p_y * 1.0) - l_centerY)
        throw({:jreturn, JR.int32(JR.jround((if p_horizontal, do: ((l_centerX + (l_dx * :math.cos(l_angle))) + (l_dy * :math.sin(l_angle))), else: ((l_centerY - (l_dx * :math.sin(l_angle))) + (l_dy * :math.cos(l_angle))))))})
    end)
  end

  def jm_sliderCoordinate(this, a1, a2, a3), do: JR.scall(MultiPlayerGameLayer, :jm_sliderCoordinate, [this, a1, a2, a3])


  def jm_initSelector(this, p_resource, p_total, p_unlocked, p_showStars, p_positions) when (is_binary(p_resource) or is_nil(p_resource)) and is_integer(p_total) and is_integer(p_unlocked) and is_boolean(p_showStars) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :selector) == GDLevelSelector.jstatic_NONE()) do
            JR.rput(this, :selector, GDLevelSelector.jnew(p_resource, p_total, p_unlocked, p_showStars, p_positions))
        end
    end)
  end

  def jm_initSelector(this, a1, a2, a3, a4, a5), do: JR.scall(MultiPlayerGameLayer, :jm_initSelector, [this, a1, a2, a3, a4, a5])


  def jm_beginMap(this, p_follow, p_round, p_rotate, p_padding, p_range, p_speed, p_left, p_top, p_areaWidth, p_areaHeight, p_shiftX, p_shiftY, p_elapsed) when is_boolean(p_follow) and is_boolean(p_round) and is_boolean(p_rotate) and is_number(p_padding) and is_number(p_range) and is_number(p_speed) and is_number(p_left) and is_number(p_top) and is_number(p_areaWidth) and is_number(p_areaHeight) and is_integer(p_shiftX) and is_integer(p_shiftY) and is_integer(p_elapsed) do
    p_padding = p_padding * 1.0
    p_range = p_range * 1.0
    p_speed = p_speed * 1.0
    p_left = p_left * 1.0
    p_top = p_top * 1.0
    p_areaWidth = p_areaWidth * 1.0
    p_areaHeight = p_areaHeight * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :minimap) == GDMinimap.jstatic_NONE()) do
            JR.rput(this, :minimap, GDMinimap.jnew())
        end
        JR.call(JR.get(this, :minimap), :jm_begin, [this, p_follow, p_round, p_rotate, p_padding, p_range, p_speed, p_left, p_top, p_areaWidth, p_areaHeight, p_shiftX, p_shiftY, p_elapsed])
    end)
  end

  def jm_beginMap(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13), do: JR.scall(MultiPlayerGameLayer, :jm_beginMap, [this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13])


  def jm_configureCharacterSelector(this, p_labels, p_bounds, p_animations) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gdObject), :jm_updateSize, [JR.aget(p_bounds, 0), JR.aget(p_bounds, 1)])
        JR.call(this, :jm_updateSize, [])
        JR.rput(this, :characterSelector, GDCharacterSelector.jnew(p_labels, p_bounds, p_animations))
    end)
  end


  def jm_configureWeaponHud(this, p_width, p_height, p_hotkeys) when is_integer(p_width) and is_integer(p_height) and is_boolean(p_hotkeys) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(JR.get(this, :gdObject), :width, p_width)
        JR.rput(JR.get(this, :gdObject), :height, p_height)
        JR.rput(this, :weaponHud, GDWeaponHud.jnew(p_width, p_height, p_hotkeys))
    end)
  end

  def jm_configureWeaponHud(this, a1, a2, a3), do: JR.scall(MultiPlayerGameLayer, :jm_configureWeaponHud, [this, a1, a2, a3])


  def jm_configureUpgradePicker(this, p_title, p_subtitle, p_rerollText, p_rerolls, p_spacing, p_pause, p_darken, p_escape) when (is_binary(p_title) or is_nil(p_title)) and (is_binary(p_subtitle) or is_nil(p_subtitle)) and (is_binary(p_rerollText) or is_nil(p_rerollText)) and is_integer(p_rerolls) and is_integer(p_spacing) and is_boolean(p_pause) and is_boolean(p_darken) and is_boolean(p_escape) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :upgradePicker, GDUpgradePicker.jnew(p_title, p_subtitle, p_rerollText, p_rerolls, p_spacing, p_pause, p_darken, p_escape))
    end)
  end

  def jm_configureUpgradePicker(this, a1, a2, a3, a4, a5, a6, a7, a8), do: JR.scall(MultiPlayerGameLayer, :jm_configureUpgradePicker, [this, a1, a2, a3, a4, a5, a6, a7, a8])


  def jm_configureCenteredText(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :centeredTextBox, true)
        JR.rput(JR.get(this, :gdObject), :width, p_width)
        JR.rput(JR.get(this, :gdObject), :height, p_height)
        JR.call(this, :jm_updateSize, [])
    end)
  end

  def jm_configureCenteredText(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_configureCenteredText, [this, a1, a2])


  def jm_hitTop(this) do
    _ = this
    (JR.call(this, :jm_getYP, []) - ((if JR.get(this, :centeredTextBox), do: JR.divide(JR.get(JR.get(this, :gdObject), :height), 2), else: 0)))
  end


  def jm_hitBottom(this) do
    _ = this
    (JR.call(this, :jm_getY2, []) - ((if JR.get(this, :centeredTextBox), do: JR.divide(JR.get(JR.get(this, :gdObject), :height), 2), else: 0)))
  end


  def jm_configureTextBackdrop(this, p_resource) when (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(GDCameraProjection.jm_getInstance(), :jm_textBackdrop, [this, p_resource])
    end)
  end

  def jm_configureTextBackdrop(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_configureTextBackdrop, [this, a1])


  def jnew(p_primitiveDrawing, p_gameLayerList, p_gameLayerDestroyedList, p_behaviorList, p_velocityInterface, p_remoteInfo, p_groupInterface, p_gdName, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_viewPosition, p_gdObject, p_animationBehavior, p_rotationAdjustment) when (is_binary(p_gdName) or is_nil(p_gdName)) and is_boolean(p_rotationAdjustment) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_primitiveDrawing, p_gameLayerList, p_gameLayerDestroyedList, p_behaviorList, p_velocityInterface, p_remoteInfo, p_groupInterface, p_gdName, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_viewPosition, p_gdObject, p_animationBehavior, p_rotationAdjustment)
    this
  end

  def jinit(this, p_primitiveDrawing, p_gameLayerList, p_gameLayerDestroyedList, p_behaviorList, p_velocityInterface, p_remoteInfo, p_groupInterface, p_gdName, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_viewPosition, p_gdObject, p_animationBehavior, p_rotationAdjustment) when (is_binary(p_gdName) or is_nil(p_gdName)) and is_boolean(p_rotationAdjustment) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        MultiPlayerGameLayer.jinit(this, p_remoteInfo, p_groupInterface, p_gdName, p_layerInfo, p_viewPosition)
        GDGameLayer.jinitfields(this)
        JR.rput(this, :primitiveDrawing, p_primitiveDrawing)
        JR.rput(this, :gameLayerList, p_gameLayerList)
        JR.rput(this, :gameLayerDestroyedList, p_gameLayerDestroyedList)
        JR.rput(this, :behaviorList, p_behaviorList)
        JR.rput(this, :gdObject, p_gdObject)
        JR.put(this, :animationPaused, false)
        JR.put(this, :projectWidth, false)
        JR.rput(this, :velocityInterface, p_velocityInterface)
        JR.call(this, :jm_initPositionXYZ, [JR.get(JR.get(this, :gdObject), :xP), JR.get(JR.get(this, :gdObject), :yP), JR.get(JR.get(this, :gdObject), :zOrder)])
        JR.call(this, :jm_initPosition, [])
        JR.rput(this, :worldImage, JR.get(p_gdObject, :sharedFrame))
        l_factories = (if (JR.alength(JR.get(this, :worldImage)) == 0), do: p_animationInterfaceFactoryInterfaceArray, else: GDGameLayer.jstatic_SHARED_FRAME_FACTORY())
        l_size = JR.alength(l_factories)
        l_spriteProjection = GDCameraProjection.jm_getInstance()
        l_rasterLimit = (if AndroidUtil.jm_isAndroid(), do: GDGameLayer.jstatic_MAX_ANDROID_SPRITE_EDGE(), else: J.Integer.jstatic_MAX_VALUE())
        l_targetWidth = JR.call(JR.get(this, :gdObject), :jm_Width, [NullGraphics.jstatic_NULL_GRAPHICS()])
        l_targetHeight = JR.call(JR.get(this, :gdObject), :jm_Height, [NullGraphics.jstatic_NULL_GRAPHICS()])
        l_longestSide = max(l_targetWidth, l_targetHeight)
        if (((l_longestSide > l_rasterLimit) && (l_targetWidth > 0)) && (l_targetHeight > 0)) do
            JR.put(this, :spriteRasterWidth, max(1, JR.int32((JR.ldiv(JR.int64(l_targetWidth * l_rasterLimit), l_longestSide)))))
            JR.put(this, :spriteRasterHeight, max(1, JR.int32((JR.ldiv(JR.int64(l_targetHeight * l_rasterLimit), l_longestSide)))))
        else
            JR.put(this, :spriteRasterWidth, 0)
            JR.put(this, :spriteRasterHeight, 0)
        end
        (jloop_n94918 = fn jloop_n94918, l_index ->
          if (l_index < l_size) do
            l_animationName = JR.call(JR.get(this, :gdObject), :jm_getAnimationFromIndex, [l_index])
            l_scaleProperties = ScaleProperties.jnew()
            JR.rput(l_scaleProperties, :scaleX, (JR.get(JR.get(this, :gdObject), :initScaleX) * JR.get(JR.get(this, :gdObject), :customScale)))
            JR.rput(l_scaleProperties, :scaleY, (JR.get(JR.get(this, :gdObject), :initScaleY) * JR.get(JR.get(this, :gdObject), :customScale)))
            JR.rput(l_scaleProperties, :scaleWidth, (if (JR.get(this, :spriteRasterWidth) > 0), do: JR.get(this, :spriteRasterWidth), else: l_targetWidth))
            JR.rput(l_scaleProperties, :scaleHeight, (if (JR.get(this, :spriteRasterHeight) > 0), do: JR.get(this, :spriteRasterHeight), else: l_targetHeight))
            if (((JR.get(this, :spriteRasterWidth) == 0) && (l_animationName != JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING))) && (JR.index_of(l_animationName, GDGameLayer.jstatic_HACK_ANIMATION_NAME()) >= 0)) do
                JR.rput(l_scaleProperties, :shouldScale, true)
            end
            if !(JR.instance_of(JR.aget(l_factories, l_index), CustomTextBoxIndexedAnimationFactory)) do
                JR.call(JR.aget(l_factories, l_index), :jm_setInitialScale, [l_scaleProperties])
            end
            jloop_n94918.(jloop_n94918, JR.int32(l_index + 1))
          end
        end
        jloop_n94918.(jloop_n94918, 0))
        JR.rput(this, :initIndexedAnimationInterfaceArrayP, JR.call(p_animationBehavior, :jm_init, [JR.get(this, :gdObject), l_factories]))
        JR.jforeach(JR.get(this, :initIndexedAnimationInterfaceArrayP), fn jitem -> JR.lset(f, :animation, jitem) end, fn ->
            JR.call(l_spriteProjection, :jm_prepareSprite, [JR.lget(f, :animation)])
        end)
        JR.call(this, :jm_setIndexedAnimationInterfaceArray, [JR.get(this, :initIndexedAnimationInterfaceArrayP)])
        if ((JR.call(JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), 0), :jm_getSize, []) >= 90) && p_rotationAdjustment) do
            JR.rput(this, :resetAnimationBehavior, ResetRotationAnimationBehavior.jm_getInstance())
        else
            JR.rput(this, :resetAnimationBehavior, ResetAnimationBehavior.jm_getInstance())
        end
        JR.call(p_animationBehavior, :jm_add, [this])
        JR.lset(f, :dimensionalBehavior, nil)
        if ((JR.alength(JR.get(this, :initIndexedAnimationInterfaceArrayP)) > 0) && JR.call(JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), 0), :jm_isThreed, [])) do
            JR.lset(f, :dimensionalBehavior, GDThreedBehavior.jnew(p_animationBehavior, JR.get(this, :initIndexedAnimationInterfaceArrayP)))
        else
            JR.lset(f, :dimensionalBehavior, GDTwodBehavior.jnew(p_animationBehavior))
        end
        JR.rput(this, :dimensionalBehavior, JR.lget(f, :dimensionalBehavior))
        JR.rput(this, :combatBaseBehaviorP, CombatBaseBehavior.jnew(DamageableBaseBehavior.jm_getInstance(), GDDestroyableSimpleBehavior.jnew(this)))
        JR.call(JR.get(this, :dimensionalBehavior), :jm_reset, [this, p_gdObject])
        JR.rput(this, :rectangleArrayOfArrays, p_rectangleArrayOfArrays)
    end)
  end


  def jm_hasCollisionMask(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (((JR.get(this, :rectangleArrayOfArrays) != nil) && (JR.alength(JR.get(this, :rectangleArrayOfArrays)) > 0)) && (JR.alength(JR.aget(JR.get(this, :rectangleArrayOfArrays), 0)) > 0)) do
            throw({:jreturn, true})
        else
            throw({:jreturn, false})
        end
    end)
  end


  def jm_setGDObject(this, p_gdObject) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.postinc(this, :assignment, 1, :int32)
        JR.rput(this, :gamepadTester, GDGamepadTester.jstatic_NONE())
        JR.rput(this, :strokeSurface, GDStrokeSurface.jstatic_EMPTY())
        if (JR.get(this, :skeleton) != GDSkeletalSprite.jstatic_EMPTY()) do
            JR.rput(this, :skeleton, GDSkeletalSprite.jstatic_EMPTY())
            JR.rput(this, :worldImage, GDGameLayer.jstatic_NO_WORLD_IMAGE())
        end
        JR.rput(this, :spriteMask, this)
        JR.put(this, :maskSource, false)
        l_size = JR.alength(JR.get(this, :initIndexedAnimationInterfaceArrayP))
        (jloop_n97246 = fn jloop_n97246, l_index ->
          if (l_index < l_size) do
            __MODULE__.jm_resetFrameTime(this, JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), l_index))
            JR.call(JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), l_index), :jm_setFrame, [JR.call(JR.get(this, :frameUtil), :jm_getFrameForAngle, [JR.int16(0), 1])])
            jloop_n97246.(jloop_n97246, JR.int32(l_index + 1))
          end
        end
        jloop_n97246.(jloop_n97246, 0))
        JR.put(p_gdObject, :angleP, JR.get(JR.get(this, :gdObject), :angleP))
        JR.call(JR.call(JR.get(this, :dimensionalBehavior), :jm_getAnimationBehavior, []), :jm_setAnimationArray, [JR.get(this, :initIndexedAnimationInterfaceArrayP)])
        JR.call(this, :jm_setIndexedAnimationInterfaceArray, [JR.get(this, :initIndexedAnimationInterfaceArrayP)])
        JR.call(JR.get(this, :dimensionalBehavior), :jm_reset, [this, p_gdObject])
        JR.rput(this, :gdObject, p_gdObject)
        JR.put(this, :animationPaused, false)
        JR.put(this, :projectWidth, false)
        JR.rput(this, :recolorizer, GDRecolorizer.jstatic_EMPTY())
        JR.put(this, :mirrored, false)
        JR.rput(this, :emitters, GDGameLayer.jstatic_NO_EMITTERS())
        JR.call(this, :jm_initPositionXYZ, [JR.get(JR.get(this, :gdObject), :xP), JR.get(JR.get(this, :gdObject), :yP), JR.get(JR.get(this, :gdObject), :zOrder)])
        JR.call(this, :jm_initPosition, [])
        JR.call(this, :jm_setDestroyed, [false])
    end)
  end


  def jm_set(this, p_gl) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_size = JR.alength(JR.get(this, :initIndexedAnimationInterfaceArrayP))
        JR.lset(f, :openGLSurfaceChangedInterface, nil)
        (jloop_n98019 = fn jloop_n98019, l_index ->
          if (l_index < l_size) do
            JR.lset(f, :openGLSurfaceChangedInterface, JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), l_index))
            JR.call(JR.lget(f, :openGLSurfaceChangedInterface), :jm_set, [p_gl])
            jloop_n98019.(jloop_n98019, JR.int32(l_index + 1))
          end
        end
        jloop_n98019.(jloop_n98019, 0))
    end)
  end


  def jm_getVelocityProperties(this) do
    _ = this
    JR.get(this, :velocityInterface)
  end


  def jm_setRotation(this, p_angleAdjustment) when is_integer(p_angleAdjustment) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :dimensionalBehavior), :jm_getAnimationBehavior, []), :jm_setRotation, [this, p_angleAdjustment])
    end)
  end

  def jm_setRotation(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setRotation, [this, a1])


  def jm_getInitIndexedAnimationInterfaceArray(this) do
    _ = this
    JR.get(this, :initIndexedAnimationInterfaceArrayP)
  end


  def jm_setIndexedAnimationInterfaceArray(this, p_animationInterface) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :indexedAnimationInterfaceArrayP, p_animationInterface)
    end)
  end


  def jm_getIndexedAnimationInterfaceArray(this) do
    _ = this
    JR.get(this, :indexedAnimationInterfaceArrayP)
  end


  def jm_getIndexedAnimationInterface(this) do
    _ = this
    JR.aget(JR.get(this, :indexedAnimationInterfaceArrayP), JR.get(JR.get(this, :gdObject), :animation))
  end


  def jm_getCombatBaseBehavior(this) do
    _ = this
    JR.get(this, :combatBaseBehaviorP)
  end


  def jm_damage(this, p_damage, p_damageType) when is_integer(p_damage) and is_integer(p_damageType) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :combatBaseBehaviorP), :jm_getDamageableBaseBehavior, []), :jm_damage, [p_damage, p_damageType])
    end)
  end

  def jm_damage(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_damage, [this, a1, a2])


  def jm_getDamage(this, p_damageType) when is_integer(p_damageType) do
    _ = this
    JR.call(JR.call(JR.get(this, :combatBaseBehaviorP), :jm_getDamageableBaseBehavior, []), :jm_getDamage, [p_damageType])
  end

  def jm_getDamage(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_getDamage, [this, a1])


  def jm_isDestroyed(this) do
    _ = this
    JR.call(JR.call(JR.get(this, :combatBaseBehaviorP), :jm_getDestroyableBaseBehavior, []), :jm_isDestroyed, [])
  end


  def jm_setDestroyed(this, p_destroyed) when is_boolean(p_destroyed) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :gameLayerList), :jm_remove, [this])
        JR.call(JR.get(this, :gameLayerDestroyedList), :jm_add, [this])
        JR.call(JR.call(JR.get(this, :combatBaseBehaviorP), :jm_getDestroyableBaseBehavior, []), :jm_setDestroyed, [p_destroyed])
    end)
  end

  def jm_setDestroyed(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setDestroyed, [this, a1])


  def jm_move(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_velocityX = JR.call(JR.call(JR.get(this, :velocityInterface), :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, [])
        l_velocityY = JR.call(JR.call(JR.get(this, :velocityInterface), :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, [])
        JR.put(this, :realX, JR.int64(JR.get(this, :realX) + l_velocityX))
        JR.put(this, :realY, JR.int64(JR.get(this, :realY) + l_velocityY))
        l_scaleFactorValue = JR.get(JR.get(this, :scaleFactorFactory), :DEFAULT_SCALE_VALUE)
        l_x = JR.int32((JR.ldiv(JR.get(this, :realX), l_scaleFactorValue)))
        l_y = JR.int32((JR.ldiv(JR.get(this, :realY), l_scaleFactorValue)))
        JR.scall(MultiPlayerGameLayer, :jm_setPosition, [this, l_x, l_y, JR.get(this, :z)])
    end)
  end


  def jm_isMovingX(this) do
    _ = this
    JR.int32((JR.divide(JR.call(JR.call(JR.get(this, :velocityInterface), :jm_getVelocityXBasicDecimalP, []), :jm_getScaled, []), JR.get(this, :SCALE_FACTOR))))
  end


  def jm_isMovingY(this) do
    _ = this
    JR.int32((JR.divide(JR.call(JR.call(JR.get(this, :velocityInterface), :jm_getVelocityYBasicDecimalP, []), :jm_getScaled, []), JR.get(this, :SCALE_FACTOR))))
  end


  def jm_setPosition(this, p_x, p_y, p_z) when is_integer(p_x) and is_integer(p_y) and is_integer(p_z) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(MultiPlayerGameLayer, :jm_setPosition, [this, p_x, p_y, p_z])
        l_scaleFactorValue = JR.get(ScaleFactorFactory.jm_getInstance(), :DEFAULT_SCALE_VALUE)
        JR.put(this, :realX, JR.int32(p_x * l_scaleFactorValue))
        JR.put(this, :realY, JR.int32(p_y * l_scaleFactorValue))
    end)
  end

  def jm_setPosition(this, a1, a2, a3), do: JR.scall(MultiPlayerGameLayer, :jm_setPosition, [this, a1, a2, a3])


  def jm_AddForceUsingPolarCoordinates(this, p_angle, p_length, p_clearing) when is_number(p_angle) and is_number(p_length) and is_number(p_clearing) do
    cond do
      true -> jm_AddForceUsingPolarCoordinates__FFF(this, p_angle, p_length, p_clearing)
    end
  end

  # Java overload AddForceUsingPolarCoordinates(FLOAT angle, FLOAT length, FLOAT clearing) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_AddForceUsingPolarCoordinates(this, a1, a2, a3), do: JR.scall(MultiPlayerGameLayer, :jm_AddForceUsingPolarCoordinates, [this, a1, a2, a3])

  def jm_AddForceUsingPolarCoordinates__DDD(this, p_angle, p_length, p_clearing) when is_number(p_angle) and is_number(p_length) and is_number(p_clearing) do
    p_angle = p_angle * 1.0
    p_length = p_length * 1.0
    p_clearing = p_clearing * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_AddForceUsingPolarCoordinates, [JR.f32(p_angle), JR.f32(p_length), JR.f32(p_clearing)])
    end)
  end

  def jm_AddForceUsingPolarCoordinates__FFF(this, p_angle, p_length, p_clearing) when is_number(p_angle) and is_number(p_length) and is_number(p_clearing) do
    p_angle = JR.f32(p_angle)
    p_length = JR.f32(p_length)
    p_clearing = JR.f32(p_clearing)
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :adjustedAngle, JR.int16(JR.d2i(p_angle)))
        JR.jwhile(fn -> (JR.int32(JR.lget(f, :adjustedAngle)) > 359) end, fn ->
            JR.lset(f, :adjustedAngle, JR.int16(JR.int32(JR.int32(JR.lget(f, :adjustedAngle)) - 360)))
        end)
        JR.jwhile(fn -> (JR.int32(JR.lget(f, :adjustedAngle)) < 0) end, fn ->
            JR.lset(f, :adjustedAngle, JR.int16(JR.int32(JR.int32(JR.lget(f, :adjustedAngle)) + 360)))
        end)
        JR.put(JR.get(this, :gdObject), :forceAngle, JR.int32(JR.lget(f, :adjustedAngle)))
        JR.call(JR.get(this, :velocityInterface), :jm_setVelocityi, [JR.int64(JR.d2l(p_length) * JR.get(this, :SCALE_FACTOR2)), JR.int32(JR.lget(f, :adjustedAngle)), 0])
        if (p_clearing == 1.0) do
            if (JR.get(this, :processor) == JR.get(this, :moveProcessor)) do
                JR.rput(this, :processor, MoveAndUpdateProcessor.jnew(this, this))
            end
        end
    end)
  end



  def jm_linearVelocityAngle(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_vx = JR.call(JR.call(JR.call(this, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, [])
        l_vy = JR.call(JR.call(JR.call(this, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, [])
        throw({:jreturn, JR.int32(JR.jround(((:math.atan2(l_vy, l_vx)) * (180.0 / :math.pi()))))})
    end)
  end


  def jm_StopForce(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :velocityInterface), :jm_setVelocityi, [0, 0, 0])
    end)
  end


  def jm_AddForce(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(JR.get(this, :velocityInterface), :jm_getVelocityXBasicDecimalP, []), :jm_setint, [JR.int32(p_x * JR.get(this, :SCALE_FACTOR2))])
        JR.call(JR.call(JR.get(this, :velocityInterface), :jm_getVelocityYBasicDecimalP, []), :jm_setint, [JR.int32(p_y * JR.get(this, :SCALE_FACTOR2))])
    end)
  end

  def jm_AddForce(this, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_AddForce, [JR.int32(JR.jround(p_x)), JR.int32(JR.jround(p_y))])
    end)
  end

  def jm_AddForce(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_AddForce, [this, a1, a2])



  def jm_rememberPlacement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :placementX, JR.get(JR.get(this, :gdObject), :xP))
        JR.put(this, :placementY, JR.get(JR.get(this, :gdObject), :yP))
        JR.put(this, :hasPlacement, true)
    end)
  end


  def jm_restorePlacement(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :titleMenu) != GDTitleMenu.jstatic_EMPTY()) do
            JR.call(JR.get(this, :titleMenu), :jm_reset, [this])
        end
        if (JR.get(this, :upgradePicker) != GDUpgradePicker.jstatic_EMPTY()) do
            JR.call(JR.get(this, :upgradePicker), :jm_reset, [])
        end
        if (JR.get(this, :characterSelector) != GDCharacterSelector.jstatic_EMPTY()) do
            JR.call(JR.get(this, :characterSelector), :jm_reset, [])
        end
        if (JR.get(this, :gameOverDialog) != GDGameOverDialog.jstatic_EMPTY()) do
            JR.call(JR.get(this, :gameOverDialog), :jm_reset, [])
        end
        if (JR.get(this, :dialogueBox) != GDDialogueBox.jstatic_EMPTY()) do
            JR.call(JR.get(this, :dialogueBox), :jm_reset, [])
        end
        JR.rput(this, :transition, GDFlashTransition.jstatic_NONE())
        JR.put(this, :textEntryActive, false)
        JR.rput(this, :textEntryValue, "")
        if (JR.get(this, :dialog) != GDSettingsDialog.jstatic_EMPTY()) do
            JR.call(JR.get(this, :dialog), :jm_reset, [this])
        end
        if (JR.get(this, :shop) != GDShopDialog.jstatic_EMPTY()) do
            JR.call(JR.get(this, :shop), :jm_reset, [this])
        end
        JR.rput(this, :floatingLabel, "")
        if JR.get(this, :hasPlacement) do
            JR.call(JR.get(this, :gdObject), :jm_setX, [JR.get(this, :placementX)])
            JR.call(JR.get(this, :gdObject), :jm_setY, [JR.get(this, :placementY)])
            JR.call(this, :jm_updatePosition, [])
        end
    end)
  end


  def jm_updatePosition(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setPosition, [JR.get(JR.get(this, :gdObject), :xP), JR.get(JR.get(this, :gdObject), :yP), JR.get(JR.get(this, :gdObject), :zOrder)])
    end)
  end


  def jm_updateSize(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setWidth, [JR.get(JR.get(this, :gdObject), :width)])
        JR.call(this, :jm_setHeight, [JR.get(JR.get(this, :gdObject), :height)])
    end)
  end


  def jm_process(this, p_timeDelta) when is_integer(p_timeDelta) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :processor), :jm_processt, [p_timeDelta])
    end)
  end

  def jm_process(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_process, [this, a1])


  def jm_updateGDObject(this, p_timeDelta) when is_integer(p_timeDelta) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(JR.get(this, :gdObject), :jm_setX, [JR.get(this, :x)])
        JR.call(JR.get(this, :gdObject), :jm_setY, [JR.get(this, :y)])
        JR.call(this, :jm_updateRotation, [p_timeDelta])
        JR.lset(f, :opacity, JR.int32(JR.get(JR.get(this, :gdObject), :opacity)))
        if (JR.lget(f, :opacity) < 0) do
            JR.lset(f, :opacity, 0)
        end
        l_size = JR.alength(JR.get(this, :initIndexedAnimationInterfaceArrayP))
        (jloop_n102848 = fn jloop_n102848, l_index ->
          if (l_index < l_size) do
            JR.call(JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), l_index), :jm_setAlpha, [JR.lget(f, :opacity)])
            JR.call(JR.get(this, :scalableProcessor), :jm_process, [this, JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), l_index)])
            if (JR.get(JR.get(this, :gdObject), :basicColor) != JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR)) do
                JR.call(JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), l_index), :jm_changeBasicColor, [JR.get(JR.get(this, :gdObject), :basicColor)])
            end
            jloop_n102848.(jloop_n102848, JR.int32(l_index + 1))
          end
        end
        jloop_n102848.(jloop_n102848, 0))
    end)
  end

  def jm_updateGDObject(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_updateGDObject, [this, a1])


  def jm_hasAnimationEnded(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_current = JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), JR.get(JR.get(this, :gdObject), :animation))
        throw({:jreturn, GDIndividualAnimationBehavior.jm_hasAnimationEnded(l_current)})
    end)
  end


  def jm_resetFrameTime(this, p_animation) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.instance_of(JR.call(p_animation, :jm_getAnimationBehavior, []), IndexedAnimationBehavior) do
            l_behavior = JR.call(p_animation, :jm_getAnimationBehavior, [])
            JR.rput(l_behavior, :elapsedTime, 0)
        end
    end)
  end


  def jm_pauseAnimation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :pausedFrame, JR.call(JR.call(this, :jm_getIndexedAnimationInterface, []), :jm_getFrame, []))
        JR.put(this, :animationPaused, true)
    end)
  end


  def jm_changeFrame(this, p_frame) when is_integer(p_frame) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.call(this, :jm_getIndexedAnimationInterface, []), :jm_setFrame, [p_frame])
        JR.put(this, :pausedFrame, p_frame)
    end)
  end

  def jm_changeFrame(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_changeFrame, [this, a1])


  def jm_advanceSingleFrame(this, p_delta, p_duration) when is_integer(p_delta) and is_integer(p_duration) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :timedAnimation) != JR.get(JR.get(this, :gdObject), :animation)) do
            JR.put(this, :timedAnimation, JR.get(JR.get(this, :gdObject), :animation))
            JR.put(this, :singleFrameElapsed, 0)
        end
        JR.put(this, :singleFrameDuration, p_duration)
        if ((!JR.get(this, :animationPaused) && (p_duration >= 0)) && (JR.get(this, :singleFrameElapsed) < p_duration)) do
            JR.put(this, :singleFrameElapsed, JR.int64(JR.get(this, :singleFrameElapsed) + JR.jround((p_delta * abs((JR.get(JR.get(this, :gdObject), :timeScale) * 1.0))))))
        end
    end)
  end

  def jm_advanceSingleFrame(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_advanceSingleFrame, [this, a1, a2])


  def jm_singleFrameEnded(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :timedAnimation) != JR.get(JR.get(this, :gdObject), :animation)) do
            throw({:jreturn, false})
        end
        throw({:jreturn, ((JR.get(this, :singleFrameDuration) >= 0) && (JR.get(this, :singleFrameElapsed) >= JR.get(this, :singleFrameDuration)))})
    end)
  end


  def jm_resetAnimation(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :pausedFrame, 0)
        JR.put(this, :timedAnimation, -1)
        __MODULE__.jm_resetFrameTime(this, JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), JR.get(JR.get(this, :gdObject), :animation)))
        JR.call(JR.get(this, :resetAnimationBehavior), :jm_resetAnimation, [JR.get(this, :indexedAnimationInterfaceArrayP), JR.get(JR.get(this, :gdObject), :animation)])
    end)
  end


  def jm_animate(this, p_timeDelta) when is_integer(p_timeDelta) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :velocityBehavior), :jm_reduce, [JR.get(this, :velocityInterface), 30, 100])
        if (JR.get(JR.get(this, :gdObject), :video) != GDVideoTimeline.jstatic_EMPTY()) do
            l_clip = JR.get(JR.get(this, :gdObject), :video)
            JR.call(l_clip, :jm_advance, [p_timeDelta])
            JR.put(JR.get(this, :gdObject), :animation, JR.call(l_clip, :jm_strip, []))
            JR.call(this, :jm_changeFrame, [JR.call(l_clip, :jm_offset, [])])
        else
            if JR.get(this, :animationPaused) do
            l_current = JR.call(this, :jm_getIndexedAnimationInterface, [])
            if (((JR.call(l_current, :jm_getFrame, []) != JR.get(this, :pausedFrame)) && (JR.get(this, :pausedFrame) >= 0)) && (JR.get(this, :pausedFrame) < JR.call(l_current, :jm_getSize, []))) do
                JR.call(l_current, :jm_setFrame, [JR.get(this, :pausedFrame)])
            end
        else
            JR.call(JR.call(JR.get(this, :dimensionalBehavior), :jm_getAnimationBehavior, []), :jm_animate, [JR.get(this, :gdObject), JR.get(this, :initIndexedAnimationInterfaceArrayP), p_timeDelta])
        end
        end
        JR.call(JR.get(this, :primitiveDrawing), :jm_nextFrame, [])
    end)
  end

  def jm_animate(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_animate, [this, a1])


  def jm_updateRotation(this, p_timeDelta) when is_integer(p_timeDelta) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :dimensionalBehavior), :jm_updateRotation, [this, p_timeDelta])
    end)
  end

  def jm_updateRotation(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_updateRotation, [this, a1])


  def jm_setScaleWidth(this, p_value) when is_number(p_value) do
    p_value = JR.f32(p_value)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(JR.get(this, :gdObject), :scaleX, p_value)
        JR.put(this, :projectWidth, (JR.call(GDCameraProjection.jm_getInstance(), :jm_supportsWidthScale, []) && (JR.get(this, :scalableProcessor) == ScalableBaseProcessor.jm_getInstance())))
        if !JR.get(this, :projectWidth) do
            JR.call(this, :jm_setScalable, [])
            JR.call(this, :jm_updateGDObject, [0])
        end
        JR.call(this, :jm_updateSize, [])
    end)
  end

  def jm_setScaleWidth(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setScaleWidth, [this, a1])


  def jm_setScalable(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :projectWidth, false)
        if (JR.get(this, :scalableProcessor) == ScalableBaseProcessor.jm_getInstance()) do
            l_size = JR.alength(JR.get(this, :initIndexedAnimationInterfaceArrayP))
            (jloop_n105632 = fn jloop_n105632, l_index ->
              if (l_index < l_size) do
                JR.call(JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), l_index), :jm_setMaxScale, [5.0, 5.0])
                jloop_n105632.(jloop_n105632, JR.int32(l_index + 1))
              end
            end
            jloop_n105632.(jloop_n105632, 0))
        end
        JR.rput(this, :scalableProcessor, ScalableProcessor.jm_getInstance())
    end)
  end


  def jm_isDestination(this, p_gdGameLayer) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_AnimationFrameCount(this) do
    _ = this
    JR.call(JR.call(this, :jm_getIndexedAnimationInterface, []), :jm_getSize, [])
  end


  def jm_paint(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_paintView, [p_graphics, JR.get(this, :viewOriginX), JR.get(this, :viewOriginY), false])
    end)
  end


  def jm_paintView(this, p_graphics, p_originX, p_originY, p_captured) when is_integer(p_originX) and is_integer(p_originY) and is_boolean(p_captured) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :maskSource) do
            throw({:jreturn, nil})
        end
        l_source = JR.get(this, :spriteMask)
        if (((l_source == this) || !JR.get(l_source, :maskSource)) || (JR.get(l_source, :assignment) != JR.get(this, :maskAssignment))) do
            __MODULE__.jm_paintContents(this, p_graphics, p_originX, p_originY, p_captured)
            throw({:jreturn, nil})
        end
        l_mask = JR.get(l_source, :gdObject)
        l_width = JR.jround((JR.get(l_mask, :width) * abs(JR.get(l_mask, :scaleX))))
        l_height = JR.jround((JR.get(l_mask, :height) * abs(JR.get(l_mask, :scaleY))))
        if ((l_width <= 0) || (l_height <= 0)) do
            throw({:jreturn, nil})
        end
        l_x = ((JR.call(l_source, :jm_getXP, []) - ((if p_captured, do: p_originX, else: JR.get(l_source, :viewOriginX)))) - JR.int32(JR.jround(((l_width * 1.0) * JR.get(l_mask, :maskAnchorX)))))
        l_y = ((JR.call(l_source, :jm_getYP, []) - ((if p_captured, do: p_originY, else: JR.get(l_source, :viewOriginY)))) - JR.int32(JR.jround(((l_height * 1.0) * JR.get(l_mask, :maskAnchorY)))))
        l_clipX = JR.call(p_graphics, :jm_getClipX, [])
        l_clipY = JR.call(p_graphics, :jm_getClipY, [])
        l_clipWidth = JR.call(p_graphics, :jm_getClipWidth, [])
        l_clipHeight = JR.call(p_graphics, :jm_getClipHeight, [])
        l_projection = GDCameraProjection.jm_getInstance()
        l_saved = JR.call(l_projection, :jm_clipViewport, [p_graphics, l_x, l_y, l_width, l_height])
        try do
            __MODULE__.jm_paintContents(this, p_graphics, p_originX, p_originY, p_captured)
        after
            JR.call(l_projection, :jm_restoreViewport, [p_graphics, l_saved, l_clipX, l_clipY, l_clipWidth, l_clipHeight])
        end
    end)
  end

  def jm_paintView(this, a1, a2, a3, a4), do: JR.scall(MultiPlayerGameLayer, :jm_paintView, [this, a1, a2, a3, a4])


  def jm_paintContents(this, p_graphics, p_originX, p_originY, p_captured) when is_integer(p_originX) and is_integer(p_originY) and is_boolean(p_captured) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.get(this, :sceneLayerVisible) do
            throw({:jreturn, nil})
        end
        if (JR.alength(JR.get(this, :transition)) != 0) do
            JR.call(JR.aget(JR.get(this, :transition), 0), :jm_paint, [p_graphics])
            throw({:jreturn, nil})
        end
        if (JR.get(this, :lightMap) != GDLightMap.jstatic_NONE()) do
            JR.call(JR.get(this, :lightMap), :jm_paint, [p_graphics])
            throw({:jreturn, nil})
        end
        if (JR.get(this, :chatBubble) != GDChatBubble.jstatic_NONE()) do
            JR.call(JR.get(this, :chatBubble), :jm_paint, [p_graphics, this])
            throw({:jreturn, nil})
        end
        try do
            JR.scall(MultiPlayerGameLayer, :jm_paintFirst, [this, p_graphics])
            l_viewPosition = JR.call(this, :jm_getViewPosition, [])
            l_x = (JR.call(l_viewPosition, :jm_getX, []) - p_originX)
            l_y = (JR.call(l_viewPosition, :jm_getY, []) - p_originY)
            if (JR.get(this, :strokeSurface) != GDStrokeSurface.jstatic_EMPTY()) do
                JR.call(JR.get(this, :strokeSurface), :jm_paint, [p_graphics, l_x, l_y])
                throw({:jreturn, nil})
            end
            if ((!p_captured && (JR.get(this, :renderView) != GDRenderView.jstatic_EMPTY())) && JR.call(JR.get(this, :renderView), :jm_paint, [p_graphics, l_x, l_y, JR.get(JR.get(this, :gdObject), :width), JR.get(JR.get(this, :gdObject), :height)])) do
                throw({:jreturn, nil})
            end
            l_zoom = (if p_captured, do: 1.0, else: JR.get(this, :viewZoom))
            l_projection = GDCameraProjection.jm_getInstance()
            l_widthScale = JR.f32((if JR.get(this, :projectWidth), do: JR.jabs(JR.get(JR.get(this, :gdObject), :scaleX)), else: 1.0))
            if (l_widthScale == 0.0) do
                throw({:jreturn, nil})
            end
            l_spriteGraphics = (if (l_widthScale == 1.0), do: p_graphics, else: JR.call(l_projection, :jm_scaleWidth, [p_graphics, l_widthScale, l_x]))
            if JR.get(this, :mirrored) do
                JR.call(l_projection, :jm_reflect, [p_graphics, l_zoom, l_y, JR.get(JR.get(this, :gdObject), :height)])
            else
                if (l_zoom != 1.0) do
                JR.call(l_projection, :jm_transform, [p_graphics, l_zoom])
            end
            end
            if (JR.get(this, :sliderAngle) != 0) do
                JR.call(l_projection, :jm_rotateSlider, [p_graphics, l_zoom, JR.get(this, :sliderAngle), JR.add(l_x, JR.divide(((JR.call(this, :jm_getX2, []) - JR.call(this, :jm_getXP, []))), 2)), JR.add(l_y, JR.divide(((JR.call(this, :jm_getY2, []) - JR.call(this, :jm_getYP, []))), 2))])
            end
            l_palette = JR.get(this, :recolorizer)
            l_fade = ((JR.get(JR.get(this, :gdObject), :opacity) < 255) && ((if (l_palette == GDRecolorizer.jstatic_EMPTY()), do: (JR.alength(JR.get(this, :worldImage)) == 0), else: (JR.get(this, :tiledImage) || (JR.alength(JR.get(this, :panelMargins)) > 0)))))
            l_previousAlpha = JR.f32((if l_fade, do: JR.call(l_projection, :jm_beginOpacity, [p_graphics, max(0.0, (JR.get(JR.get(this, :gdObject), :opacity) / 255.0))]), else: 1.0))
            try do
                if (JR.get(this, :field) != GDMarchingField.jstatic_EMPTY()) do
                    JR.call(JR.get(this, :field), :jm_paintFill, [p_graphics])
                end
                if ((JR.get(this, :fieldMask) != GDMarchingField.jstatic_EMPTY()) && (JR.alength(JR.get(this, :worldImage)) > 0)) do
                    JR.call(JR.get(this, :fieldMask), :jm_paint, [l_spriteGraphics, JR.aget(JR.get(this, :worldImage), 0), l_x, l_y])
                    throw({:jreturn, nil})
                end
                if (JR.alength(JR.get(this, :emitters)) != 0) do
                    JR.call(JR.aget(JR.get(this, :emitters), 0), :jm_paint, [p_graphics, l_x, l_y])
                    throw({:jreturn, nil})
                end
                if (JR.get(this, :pathOverlay) != GDPathMotion.jstatic_EMPTY()) do
                    JR.call(JR.get(this, :pathOverlay), :jm_paint, [this, p_graphics, l_x, l_y])
                end
                if (JR.get(this, :viewControl) != GDViewControl.jstatic_EMPTY()) do
                    JR.call(JR.get(this, :viewControl), :jm_paint, [p_graphics, l_x, l_y])
                    throw({:jreturn, nil})
                end
                if (JR.get(this, :dialogueBox) != GDDialogueBox.jstatic_EMPTY()) do
                    JR.call(JR.get(this, :dialogueBox), :jm_paint, [p_graphics, l_x, l_y, JR.get(JR.get(this, :gdObject), :width), JR.get(JR.get(this, :gdObject), :height)])
                    throw({:jreturn, nil})
                end
                if (JR.get(this, :gameOverDialog) != GDGameOverDialog.jstatic_EMPTY()) do
                    JR.call(JR.get(this, :gameOverDialog), :jm_paint, [p_graphics, l_x, l_y, JR.get(JR.get(this, :gdObject), :width), JR.get(JR.get(this, :gdObject), :height)])
                    throw({:jreturn, nil})
                end
                if (JR.get(this, :questPanel) != Panel.jstatic_EMPTY()) do
                    JR.call(JR.get(this, :questPanel), :jm_paint, [p_graphics, l_x, l_y])
                    throw({:jreturn, nil})
                end
                if (JR.get(this, :characterSelector) != GDCharacterSelector.jstatic_EMPTY()) do
                    JR.call(JR.get(this, :characterSelector), :jm_paint, [p_graphics, l_x, l_y])
                    throw({:jreturn, nil})
                end
                if (JR.get(this, :weaponHud) != GDWeaponHud.jstatic_EMPTY()) do
                    JR.call(JR.get(this, :weaponHud), :jm_paint, [p_graphics, l_x, l_y, :os.system_time(:millisecond)])
                    throw({:jreturn, nil})
                end
                if (JR.alength(JR.get(this, :gamepadTester)) > 0) do
                    JR.call(JR.aget(JR.get(this, :gamepadTester), 0), :jm_paint, [p_graphics, this, l_x, l_y])
                    throw({:jreturn, nil})
                end
                if (JR.get(this, :upgradePicker) != GDUpgradePicker.jstatic_EMPTY()) do
                    JR.call(JR.get(this, :upgradePicker), :jm_paint, [p_graphics, l_x, l_y, JR.get(JR.get(this, :gdObject), :width), JR.get(JR.get(this, :gdObject), :height)])
                    throw({:jreturn, nil})
                end
                if (JR.get(this, :abilities) != GDAbilityBar.jstatic_EMPTY()) do
                    JR.call(JR.get(this, :abilities), :jm_paint, [p_graphics, l_x, l_y])
                    throw({:jreturn, nil})
                end
                if ((JR.get(this, :buttonEffect) != GDButtonEffect.jstatic_EMPTY()) && JR.call(JR.get(this, :buttonEffect), :jm_paint, [p_graphics, l_x, l_y])) do
                    throw({:jreturn, nil})
                end
                if (JR.get(this, :scrollView) != GDScrollView.jstatic_EMPTY()) do
                    JR.call(JR.get(this, :scrollView), :jm_paint, [p_graphics, l_x, l_y])
                    throw({:jreturn, nil})
                end
                if ((JR.get(this, :styledText) != GDRichText.jstatic_NONE()) && JR.call(JR.get(this, :styledText), :jm_paint, [p_graphics, this, l_x, l_y])) do
                    JR.call(JR.get(this, :primitiveDrawing), :jm_paintXY, [p_graphics, l_x, l_y])
                else
                    if ((JR.alength(JR.get(this, :worldImage)) > 0) || (l_palette != GDRecolorizer.jstatic_EMPTY())) do
                    l_image = (if (l_palette == GDRecolorizer.jstatic_EMPTY()), do: JR.aget(JR.get(this, :worldImage), 0), else: JR.call(l_palette, :jm_frame, [JR.get(JR.get(this, :gdObject), :animation), JR.call(JR.call(this, :jm_getIndexedAnimationInterface, []), :jm_getFrame, [])]))
                    if JR.get(this, :pathFrame) do
                        l_sx = JR.jabs(JR.get(JR.get(this, :gdObject), :scaleX))
                        l_sy = JR.jabs(JR.get(JR.get(this, :gdObject), :scaleY))
                        JR.call(l_image, :jm_draw, [p_graphics, JR.int32(l_x - JR.int32(JR.jround((JR.get(this, :pathOriginX) * (l_sx * 1.0))))), JR.int32(l_y - JR.int32(JR.jround((JR.get(this, :pathOriginY) * (l_sy * 1.0))))), JR.call(JR.get(this, :gdObject), :jm_Angle, []), JR.jround((JR.get(JR.get(this, :gdObject), :width) * l_sx)), JR.jround((JR.get(JR.get(this, :gdObject), :height) * l_sy))])
                    else
                        if (JR.alength(JR.get(this, :panelMargins)) > 0) do
                        JR.call(l_image, :jm_panel, [p_graphics, l_x, l_y, JR.get(JR.get(this, :gdObject), :width), JR.get(JR.get(this, :gdObject), :height), JR.get(this, :panelMargins), JR.get(this, :panelTiled)])
                    else
                        if JR.get(this, :tiledImage) do
                        JR.call(l_image, :jm_tile, [p_graphics, l_x, l_y, JR.get(JR.get(this, :gdObject), :width), JR.get(JR.get(this, :gdObject), :height), JR.int32(JR.d2i(:math.floor(JR.get(this, :textureOffsetX)))), JR.int32(JR.d2i(:math.floor(JR.get(this, :textureOffsetY)))), JR.int32(JR.get(JR.get(this, :gdObject), :opacity))])
                    else
                        l_rgb = (if (JR.get(JR.get(this, :gdObject), :basicColor) == JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR)), do: JR.int32(0xffffff), else: JR.bit_and(JR.call(JR.get(JR.get(this, :gdObject), :basicColor), :jm_intValue, []), JR.int32(0xffffff)))
                        l_opacity = max(0, min(255, JR.int32(JR.get(JR.get(this, :gdObject), :opacity))))
                        if ((((((((JR.get(this, :worldImage) == JR.get(JR.get(this, :gdObject), :sharedFrame)) && (JR.alength(JR.get(this, :worldImage)) > 0)) && (l_palette == GDRecolorizer.jstatic_EMPTY())) && (l_rgb == JR.int32(0xffffff))) && (l_opacity == 255)) && (JR.int32(JR.call(JR.get(this, :gdObject), :jm_Angle, [])) == 0)) && (JR.get(JR.get(this, :gdObject), :width) == JR.call(JR.call(l_image, :jm_getSource, []), :jm_getWidth, []))) && (JR.get(JR.get(this, :gdObject), :height) == JR.call(JR.call(l_image, :jm_getSource, []), :jm_getHeight, []))) do
                            JR.call(p_graphics, :jm_drawImage, [JR.call(l_image, :jm_getSource, []), l_x, l_y, JR.bit_or(Graphics.jstatic_LEFT(), Graphics.jstatic_TOP())])
                        else
                            JR.call(l_image, :jm_draw, [p_graphics, JR.int32(l_x - JR.call(JR.get(this, :skeleton), :jm_offsetX, [JR.get(JR.get(this, :gdObject), :width)])), JR.int32(l_y - JR.call(JR.get(this, :skeleton), :jm_offsetY, [JR.get(JR.get(this, :gdObject), :height)])), JR.call(JR.get(this, :gdObject), :jm_Angle, []), JR.get(JR.get(this, :gdObject), :width), JR.get(JR.get(this, :gdObject), :height), Bitwise.bor(JR.int32(Bitwise.bsl(l_opacity, 24)), l_rgb)])
                        end
                    end
                    end
                    end
                else
                    if (JR.get(this, :bitmapText) == GDBitmapText.jstatic_EMPTY()) do
                    if JR.get(this, :centeredTextBox) do
                        l_text = JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), 0)
                        l_textX = JR.add(l_x, JR.divide(((JR.get(JR.get(this, :gdObject), :width) - JR.call(l_text, :jm_getWidth, []))), 2))
                        l_textY = (l_y - JR.divide(JR.call(l_text, :jm_getFontHeight, []), 2))
                        JR.call(JR.aget(JR.get(this, :indexedAnimationInterfaceArrayP), JR.get(JR.get(this, :gdObject), :animation)), :jm_paintXY, [l_spriteGraphics, l_textX, l_textY])
                    else
                        if (JR.get(this, :spriteRasterWidth) > 0) do
                        l_width = JR.get(JR.get(this, :gdObject), :width)
                        l_height = JR.get(JR.get(this, :gdObject), :height)
                        l_left = JR.call(l_spriteGraphics, :jm_getClipX, [])
                        l_top = JR.call(l_spriteGraphics, :jm_getClipY, [])
                        l_clipWidth = JR.call(l_spriteGraphics, :jm_getClipWidth, [])
                        l_clipHeight = JR.call(l_spriteGraphics, :jm_getClipHeight, [])
                        l_saved = JR.call(l_projection, :jm_clipViewport, [l_spriteGraphics, l_x, l_y, l_width, l_height])
                        try do
                            l_transformed = JR.call(l_projection, :jm_viewport, [l_spriteGraphics, l_x, l_y, JR.fdiv(JR.i2f(l_width), JR.i2f(JR.get(this, :spriteRasterWidth))), JR.fdiv(JR.i2f(l_height), JR.i2f(JR.get(this, :spriteRasterHeight)))])
                            JR.call(JR.aget(JR.get(this, :indexedAnimationInterfaceArrayP), JR.get(JR.get(this, :gdObject), :animation)), :jm_paintXY, [l_spriteGraphics, (if l_transformed, do: 0, else: l_x), (if l_transformed, do: 0, else: l_y)])
                        after
                            JR.call(l_projection, :jm_restoreViewport, [l_spriteGraphics, l_saved, l_left, l_top, l_clipWidth, l_clipHeight])
                        end
                    else
                        JR.call(JR.aget(JR.get(this, :indexedAnimationInterfaceArrayP), JR.get(JR.get(this, :gdObject), :animation)), :jm_paintXY, [l_spriteGraphics, l_x, l_y])
                    end
                    end
                    JR.call(JR.get(this, :primitiveDrawing), :jm_paintXY, [p_graphics, l_x, l_y])
                else
                    if (JR.get(JR.get(this, :gdObject), :opacity) > 0) do
                    JR.call(JR.get(this, :bitmapText), :jm_paint, [p_graphics, l_x, l_y])
                end
                end
                end
                end
            after
                if l_fade do
                    JR.call(l_projection, :jm_endOpacity, [p_graphics, l_previousAlpha])
                end
                if (((JR.get(this, :sliderAngle) != 0) || JR.get(this, :mirrored)) || (l_zoom != 1.0)) do
                    JR.call(l_projection, :jm_transform, [p_graphics, 1.0])
                end
            end
            if (JR.get(this, :titleMenu) != GDTitleMenu.jstatic_EMPTY()) do
                JR.call(JR.get(this, :titleMenu), :jm_paint, [p_graphics, l_x, l_y])
            end
            if (JR.get(this, :dialog) != GDSettingsDialog.jstatic_EMPTY()) do
                JR.call(JR.get(this, :dialog), :jm_paint, [p_graphics, l_x, l_y])
            end
            if (JR.get(this, :shop) != GDShopDialog.jstatic_EMPTY()) do
                JR.call(JR.get(this, :shop), :jm_paint, [p_graphics, l_x, l_y])
            end
            if !(JR.get(this, :floatingLabel) == "") do
                GDShopDialog.jm_paintNotice(p_graphics, l_x, l_y, JR.get(this, :floatingLabel))
            end
            if (JR.get(this, :selector) != GDLevelSelector.jstatic_NONE()) do
                JR.call(JR.get(this, :selector), :jm_paint, [p_graphics, l_x, l_y])
            end
            if (JR.get(this, :minimap) != GDMinimap.jstatic_NONE()) do
                JR.call(JR.get(this, :minimap), :jm_paint, [p_graphics, l_x, l_y])
            end
            if (((!p_captured && !AndroidUtil.jm_isAndroid()) && (JR.get(this, :bitmapText) == GDBitmapText.jstatic_EMPTY())) && (JR.alength(JR.get(this, :worldImage)) == 0)) do
                JR.call(this, :jm_paintDebug, [p_graphics])
            end
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "paint", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end

  def jm_paintContents(this, a1, a2, a3, a4), do: JR.scall(MultiPlayerGameLayer, :jm_paintContents, [this, a1, a2, a3, a4])


  def jm_paintThreed(this, p_graphics) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.get(this, :sceneLayerVisible) do
            throw({:jreturn, nil})
        end
        try do
            l_viewPosition = JR.call(this, :jm_getViewPosition, [])
            l_x = (JR.call(l_viewPosition, :jm_getX, []) - JR.get(this, :viewOriginX))
            l_y = (JR.call(l_viewPosition, :jm_getY, []) - JR.get(this, :viewOriginY))
            l_z = JR.call(l_viewPosition, :jm_getZ, [])
            JR.call(JR.aget(JR.get(this, :indexedAnimationInterfaceArrayP), JR.get(JR.get(this, :gdObject), :animation)), :jm_paintThreedXYZ, [p_graphics, l_x, l_y, l_z])
            JR.call(JR.get(this, :primitiveDrawing), :jm_paintThreedXYZ, [p_graphics, l_x, l_y, l_z])
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "Exception", J.Exception) ->
                        JR.lset(f, :e, jexception)
            JR.call(JR.get(this, :logUtil), :jm_put, [JR.get(JR.get(this, :commonStrings), :EXCEPTION), this, "paintThreed", JR.lget(f, :e)])
                    true -> throw({:jexception, jexception})
                end
        end
    end)
  end


  def jm_paintPoints(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_paintAngle(this, p_angle, p_graphics) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_adjustedAngle = JR.int32(p_angle)
    end)
  end

  def jm_paintAngle(this, a1, a2), do: JR.scall(MultiPlayerGameLayer, :jm_paintAngle, [this, a1, a2])


  def jm_paintDebug(this, p_graphics) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.get(this, :sceneLayerVisible) do
            throw({:jreturn, nil})
        end
        JR.scall(MultiPlayerGameLayer, :jm_paintDebug, [this, p_graphics])
        JR.call(JR.call(this, :jm_getCollidableInferface, []), :jm_paint, [this, p_graphics])
    end)
  end


  def jm_setBasicColor(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), 0), :jm_setBasicColorP, [p_basicColor])
    end)
  end


  def jm_setBackgroundBasicColor(this, p_basicColor) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), 0), :jm_setBackgroundBasicColorP, [p_basicColor])
    end)
  end


  def jm_setText(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setText, [JR.str(p_value)])
    end)
  end

  def jm_setText(this, p_text) when (is_binary(p_text) or is_nil(p_text)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_textInterface = (JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), 0))
        if (p_text == nil) do
            JR.call(l_textInterface, :jm_setTextWithOnMeasure, [JR.get(JR.get(this, :stringUtil), :EMPTY_STRING), JR.get(this, :textChangeListener)])
        else
            JR.call(l_textInterface, :jm_setTextWithOnMeasure, [p_text, JR.get(this, :textChangeListener)])
        end
    end)
  end

  def jm_setText(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setText, [this, a1])



  def jm_onMeasure(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_Text(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if JR.get(this, :textEntryActive) do
            throw({:jreturn, JR.get(this, :textEntryValue)})
        end
        l_textInterface = (JR.aget(JR.get(this, :initIndexedAnimationInterfaceArrayP), 0))
        throw({:jreturn, JR.call(l_textInterface, :jm_getText, [])})
    end)
  end


  def jm_getDimensionalBehavior(this) do
    _ = this
    JR.get(this, :dimensionalBehavior)
  end


  def jm_setValue(this, p_value) when is_integer(p_value) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end

  def jm_setValue(this, a1), do: JR.scall(MultiPlayerGameLayer, :jm_setValue, [this, a1])


  def jm_Value(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_toStringAppend(this, p_stringBuffer) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(MultiPlayerGameLayer, :jm_toStringAppend, [this, p_stringBuffer])
        if (JR.get(this, :dimensionalBehavior) != nil) do
            JR.call(JR.call(JR.get(this, :dimensionalBehavior), :jm_getAnimationBehavior, []), :jm_toString, [JR.get(this, :gdObject), p_stringBuffer])
        end
        JR.call(p_stringBuffer, :jm_append, [JR.call(JR.get(this, :gdObject), :jm_toString, [])])
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_stringBuffer = StringMaker.jnew()
        JR.call(this, :jm_toStringAppend, [l_stringBuffer])
        throw({:jreturn, JR.call(l_stringBuffer, :jm_toString, [])})
    end)
  end
end


