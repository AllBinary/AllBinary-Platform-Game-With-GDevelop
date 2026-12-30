# Generated Code Do Not Modify
# package org.allbinary.game.canvas

# One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
defmodule GDInstruction do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: GDInstructionOperands
  def jstatic_method?(:jm_copyValue, 1), do: true
  def jstatic_method?(:jm_tileOverlap, 5), do: true
  def jstatic_method?(:jm_intersectsTiles, 2), do: true
  def jstatic_method?(:jm_orbitContact, 3), do: true
  def jstatic_method?(:jm_fieldContact, 3), do: true
  def jstatic_method?(:jm_intersects, 2), do: true
  def jstatic_method?(:jm_restrictLinkSource, 2), do: true
  def jstatic_method?(:jm_unlinkAll, 1), do: true
  def jstatic_method?(:jm_link, 2), do: true
  def jstatic_method?(:jm_bombCoordinate, 1), do: true
  def jstatic_method?(:jm_around, 3), do: true
  def jstatic_method?(:jm_moveStackRange, 5), do: true
  def jstatic_method?(:jm_tintColor, 1), do: true
  def jstatic_method?(:jm_clamp, 4), do: true
  def jstatic_method?(:jm_hit, 9), do: true
  def jstatic_method?(:jm_boxHit, 8), do: true
  def jstatic_method?(:jm_hitPolygon, 6), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_recolor), do: GDGameLayer
  def jparam_type(:jm_withFloodTiles), do: GDExtensionObjectList
  def jparam_type(:jm_withSatellite), do: GDExtensionObjectList
  def jparam_type(:jm_orbit), do: GDGameLayer
  def jparam_type(:jm_withJoystick), do: GDExtensionObjectList
  def jparam_type(:jm_storageExists), do: JObject
  def jparam_type(:jm_storage), do: AbeClientInformationInterface
  def jparam_type(:jm_storageJson), do: JObject
  def jparam_type(:jm_jsonValue), do: JObject
  def jparam_type(:jm_withSettingsClient), do: AbeClientInformationInterface
  def jparam_type(:jm_afterDirectoryCreation), do: String
  def jparam_type(:jm_matchesNumbers), do: GDObject
  def jparam_type(:jm_matchesCaptions), do: GDGameLayer
  def jparam_type(:jm_matchesStrings), do: GDObject
  def jparam_type(:jm_withPointerSelection), do: String
  def jparam_type(:jm_canPutBomb), do: GDGameLayer
  def jparam_type(:jm_putBomb), do: GDGameLayer
  def jparam_type(:jm_test), do: GDGameLayer
  def jparam_type(:jm_reflect), do: GDExtensionObjectList
  def jparam_type(:jm_bounce), do: GDGameLayer
  def jparam_type(:jm_change), do: GDGameLayer
  def jparam_type(_), do: nil

def jstatic_NO_PICK(), do: JR.static_get(__MODULE__, :NO_PICK, fn -> nil end)
  def jstatic_set_NO_PICK(value), do: JR.static_put(__MODULE__, :NO_PICK, value)
def jstatic_NO_ORBIT(), do: JR.static_get(__MODULE__, :NO_ORBIT, fn -> nil end)
  def jstatic_set_NO_ORBIT(value), do: JR.static_put(__MODULE__, :NO_ORBIT, value)
def jstatic_NO_RECOLOR_IMAGES(), do: JR.static_get(__MODULE__, :NO_RECOLOR_IMAGES, fn -> nil end)
  def jstatic_set_NO_RECOLOR_IMAGES(value), do: JR.static_put(__MODULE__, :NO_RECOLOR_IMAGES, value)
def jstatic_NO_RECOLOR_NAMES(), do: JR.static_get(__MODULE__, :NO_RECOLOR_NAMES, fn -> nil end)
  def jstatic_set_NO_RECOLOR_NAMES(value), do: JR.static_put(__MODULE__, :NO_RECOLOR_NAMES, value)
def jstatic_NO_SAVE_BINDINGS(), do: JR.static_get(__MODULE__, :NO_SAVE_BINDINGS, fn -> nil end)
  def jstatic_set_NO_SAVE_BINDINGS(value), do: JR.static_put(__MODULE__, :NO_SAVE_BINDINGS, value)
def jstatic_NO_TESTER_CONTROLS(), do: JR.static_get(__MODULE__, :NO_TESTER_CONTROLS, fn -> nil end)
  def jstatic_set_NO_TESTER_CONTROLS(value), do: JR.static_put(__MODULE__, :NO_TESTER_CONTROLS, value)
def jstatic_NO_DEFAULTS(), do: JR.static_get(__MODULE__, :NO_DEFAULTS, fn -> nil end)
  def jstatic_set_NO_DEFAULTS(value), do: JR.static_put(__MODULE__, :NO_DEFAULTS, value)
def jstatic_NO_HEALTH_DEFAULTS(), do: JR.static_get(__MODULE__, :NO_HEALTH_DEFAULTS, fn -> nil end)
  def jstatic_set_NO_HEALTH_DEFAULTS(value), do: JR.static_put(__MODULE__, :NO_HEALTH_DEFAULTS, value)
def jstatic_NO_CONTACT(), do: JR.static_get(__MODULE__, :NO_CONTACT, fn -> nil end)
  def jstatic_set_NO_CONTACT(value), do: JR.static_put(__MODULE__, :NO_CONTACT, value)
def jstatic_BOMB_CELL(), do: 48
  def jstatic_set_BOMB_CELL(value), do: JR.static_put(__MODULE__, :BOMB_CELL, value)
def jstatic_BOMB_CLEARANCE(), do: 59
  def jstatic_set_BOMB_CLEARANCE(value), do: JR.static_put(__MODULE__, :BOMB_CLEARANCE, value)
def jstatic_BOMB_DEPTH(), do: 10
  def jstatic_set_BOMB_DEPTH(value), do: JR.static_put(__MODULE__, :BOMB_DEPTH, value)
def jstatic_NO_MASKS(), do: JR.static_get(__MODULE__, :NO_MASKS, fn -> nil end)
  def jstatic_set_NO_MASKS(value), do: JR.static_put(__MODULE__, :NO_MASKS, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_PICK, fn -> jstatic_set_NO_PICK(JR.anew(0, nil)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_ORBIT, fn -> jstatic_set_NO_ORBIT(Orbit.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_RECOLOR_IMAGES, fn -> jstatic_set_NO_RECOLOR_IMAGES(JR.anew_of(0, fn -> JR.anew(0, nil) end)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_RECOLOR_NAMES, fn -> jstatic_set_NO_RECOLOR_NAMES(JR.anew_of(0, fn -> JR.anew(0, nil) end)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_SAVE_BINDINGS, fn -> jstatic_set_NO_SAVE_BINDINGS(Definition.jnew()) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_TESTER_CONTROLS, fn -> jstatic_set_NO_TESTER_CONTROLS(JR.anew_of(0, fn -> JR.anew(0, nil) end)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_DEFAULTS, fn -> jstatic_set_NO_DEFAULTS(JR.anew(0, nil)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_HEALTH_DEFAULTS, fn -> jstatic_set_NO_HEALTH_DEFAULTS(JR.anew_of(0, fn -> JR.anew(0, nil) end)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_CONTACT, fn -> jstatic_set_NO_CONTACT(JR.anew(0, 0.0, "D")) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_MASKS, fn -> jstatic_set_NO_MASKS(JR.anew(0, nil)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :type, nil)
    JR.put(this, :parameters, nil)
    JR.put(this, :inverted, false)
    JR.put(this, :channels, nil)
    JR.put(this, :creationBindings, nil)
    JR.put(this, :orbitDefaults, nil)
    JR.put(this, :namedObjects, nil)
    JR.put(this, :dungeonImages, nil)
    JR.put(this, :sliceImages, nil)
    JR.put(this, :recolorImages, nil)
    JR.put(this, :recolorNames, nil)
    JR.put(this, :targetCollision, 0)
    JR.put(this, :maskAnchorX, 0.0)
    JR.put(this, :maskAnchorY, 0.0)
    JR.put(this, :collisionContext, nil)
    JR.put(this, :createSource, nil)
    JR.put(this, :collisionActionOffset, 0)
    JR.put(this, :choiceBounds, nil)
    JR.put(this, :choiceName, nil)
    JR.put(this, :selectionBoxes, nil)
    JR.put(this, :boxColor, 0)
    JR.put(this, :drawingStyle, false)
    JR.put(this, :roomView, false)
    JR.put(this, :initialMotionSetting, 0.0)
    JR.put(this, :floodTiles, nil)
    JR.put(this, :bubble, nil)
    JR.put(this, :bubbleText, nil)
    JR.put(this, :bubbleInitial, nil)
    JR.put(this, :resultNode, 0)
    JR.put(this, :saveBindings, nil)
    JR.put(this, :sceneConditionArguments, 0)
    JR.put(this, :noticeDistance, 0.0)
    JR.put(this, :noticeSeconds, 0.0)
    JR.put(this, :directoryResult, nil)
    JR.put(this, :testerControls, nil)
    JR.put(this, :testerWidth, 0)
    JR.put(this, :testerHeight, 0)
    JR.put(this, :testerSceneWidth, 0)
    JR.put(this, :testerSceneHeight, 0)
    JR.put(this, :absorptionSource, 0)
    JR.put(this, :absorptionTarget, 0)
    JR.put(this, :numberFilters, nil)
    JR.put(this, :stringFilters, nil)
    JR.put(this, :captionFilters, nil)
    JR.put(this, :behaviorExpressions, nil)
    JR.put(this, :behaviorAction, false)
    JR.put(this, :behaviorDefaults, nil)
    JR.put(this, :accumulatedForce, false)
    JR.put(this, :healthDefaults, nil)
    JR.put(this, :swipeSeconds, 0.0)
    JR.put(this, :swipeDistance, 0.0)
    JR.put(this, :pointerFilter, false)
    JR.put(this, :buttonFilter, nil)
    JR.put(this, :buttonInverted, false)
    JR.put(this, :originX, 0.0)
    JR.put(this, :originY, 0.0)
    JR.put(this, :objectSlot, 0)
    JR.put(this, :createdOrbitTarget, false)
    JR.put(this, :fieldCellWidth, 0)
    JR.put(this, :fieldCellHeight, 0)
    JR.put(this, :newestStackMember, false)
    JR.put(this, :platformCollisionSelection, false)
    JR.put(this, :collisionSlot, 0)
    JR.put(this, :iteratedCollisionTarget, false)
    JR.put(this, :pairSelection, false)
    JR.put(this, :movingPair, false)
    JR.put(this, :pairFrame, 0)
    JR.put(this, :previousPairX, 0)
    JR.put(this, :previousPairY, 0)
    JR.put(this, :unlinkOnDelete, false)
    JR.put(this, :cameraPointer, 0)
    JR.put(this, :previousPointerX, 0)
    JR.put(this, :previousPointerY, 0)
    JR.put(this, :distanceTargets, false)
    JR.put(this, :spawnTarget, nil)
    JR.put(this, :rayMasks, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
        
        
        JR.rput(this, :creationBindings, J.ArrayList.jnew())
        JR.rput(this, :orbitDefaults, GDInstruction.jstatic_NO_ORBIT())
        JR.rput(this, :namedObjects, J.HashMap.jnew())
        JR.rput(this, :dungeonImages, J.HashMap.jnew())
        JR.rput(this, :sliceImages, J.HashMap.jnew())
        JR.rput(this, :recolorImages, GDInstruction.jstatic_NO_RECOLOR_IMAGES())
        JR.rput(this, :recolorNames, GDInstruction.jstatic_NO_RECOLOR_NAMES())
        JR.put(this, :targetCollision, -1)
        
        
        JR.rput(this, :collisionContext, GDInstruction.jstatic_NO_PICK())
        JR.rput(this, :createSource, GDInstruction.jstatic_NO_PICK())
        JR.put(this, :collisionActionOffset, -1)
        JR.rput(this, :choiceBounds, JR.anew(0, 0, "I"))
        JR.rput(this, :choiceName, "")
        JR.rput(this, :selectionBoxes, JR.anew(0, nil))
        
        
        
        
        JR.rput(this, :floodTiles, JR.anew(0, nil))
        JR.rput(this, :bubble, GDChatBubble.jstatic_NONE())
        JR.rput(this, :bubbleText, JR.anew(0, nil))
        JR.rput(this, :bubbleInitial, JR.anew(0, nil))
        JR.put(this, :resultNode, -1)
        JR.rput(this, :saveBindings, GDInstruction.jstatic_NO_SAVE_BINDINGS())
        JR.put(this, :sceneConditionArguments, -1)
        
        
        JR.rput(this, :directoryResult, "")
        JR.rput(this, :testerControls, GDInstruction.jstatic_NO_TESTER_CONTROLS())
        
        
        
        
        JR.put(this, :absorptionSource, -1)
        JR.put(this, :absorptionTarget, -1)
        JR.rput(this, :numberFilters, J.ArrayList.jnew())
        JR.rput(this, :stringFilters, J.ArrayList.jnew())
        JR.rput(this, :captionFilters, J.ArrayList.jnew())
        JR.rput(this, :behaviorExpressions, J.HashMap.jnew())
        
        JR.rput(this, :behaviorDefaults, GDInstruction.jstatic_NO_DEFAULTS())
        
        JR.rput(this, :healthDefaults, GDInstruction.jstatic_NO_HEALTH_DEFAULTS())
        
        
        
        JR.rput(this, :buttonFilter, "")
        
        
        
        JR.put(this, :objectSlot, -1)
        
        
        
        
        
        JR.put(this, :collisionSlot, -1)
        
        
        
        JR.put(this, :pairFrame, -1)
        
        
        
        JR.put(this, :cameraPointer, -1)
        
        
        
        JR.rput(this, :spawnTarget, JR.anew(1, nil))
        JR.rput(this, :rayMasks, GDInstruction.jstatic_NO_MASKS())
    nil
  end


  def jnew(p_scene, p_game, p_channels, p_type, p_inverted, p_parameters) when (is_binary(p_type) or is_nil(p_type)) and is_boolean(p_inverted) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_scene, p_game, p_channels, p_type, p_inverted, p_parameters)
    this
  end

  def jinit(this, p_scene, p_game, p_channels, p_type, p_inverted, p_parameters) when (is_binary(p_type) or is_nil(p_type)) and is_boolean(p_inverted) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        GDInstructionOperands.jinit(this, p_scene, p_game)
        GDInstruction.jinitfields(this)
        JR.rput(this, :type, p_type)
        if (((((("DialogueTree::KeyPressed" == p_type) || ("DialogueTree::KeyReleased" == p_type)) || ("KeyFromTextPressed" == p_type)) || ("KeyFromTextReleased" == p_type)) || ("AnyKeyPressed" == p_type)) || ("AnyKeyReleased" == p_type)) do
            GDGameInputProcessor.jm_registerLetterInput(p_scene)
        end
        JR.put(this, :inverted, p_inverted)
        JR.rput(this, :channels, p_channels)
        JR.rput(this, :parameters, p_parameters)
    end)
  end


  def jm_withDungeonObject(this, p_name, p_image, p_binding) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_image) or is_nil(p_image)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :dungeonImages), :jm_put, [p_name, p_image])
        throw({:jreturn, __MODULE__.jm_withNamedObject(this, p_name, p_binding)})
    end)
  end

  def jm_withDungeonObject(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_withDungeonObject, [this, a1, a2, a3])


  def jm_withRecolorFrames(this, p_names) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :recolorNames, p_names)
        throw({:jreturn, this})
    end)
  end


  def jm_recolor(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.alength(JR.get(this, :recolorImages)) == 0) do
            if (JR.alength(JR.get(this, :recolorNames)) == 0) do
                throw({:jexception, JR.exception("IllegalStateException", "Missing Recolorizer frames " <> JR.str(JR.get(JR.get(p_layer, :gdObject), :name)))})
            end
            l_images = JR.anew(JR.alength(JR.get(this, :recolorNames)), nil)
            (jloop_n87822 = fn jloop_n87822, l_i ->
              if (l_i < JR.alength(JR.get(this, :recolorNames))) do
                l_names = JR.aget(JR.get(this, :recolorNames), l_i)
                if (JR.alength(l_names) == 0) do
                    throw({:jexception, JR.exception("IllegalStateException", "Empty Recolorizer animation " <> JR.str(l_i))})
                end
                JR.aset(l_images, l_i, JR.anew(JR.alength(l_names), nil))
                (jloop_n88028 = fn jloop_n88028, l_j ->
                  if (l_j < JR.alength(l_names)) do
                    JR.aset(JR.aget(l_images, l_i), l_j, JR.aget(JR.call(JR.get(this, :state), :jm_worldImage, [JR.aget(l_names, l_j)]), 0))
                    jloop_n88028.(jloop_n88028, JR.int32(l_j + 1))
                  end
                end
                jloop_n88028.(jloop_n88028, 0))
                jloop_n87822.(jloop_n87822, JR.int32(l_i + 1))
              end
            end
            jloop_n87822.(jloop_n87822, 0))
            JR.rput(this, :recolorImages, l_images)
        end
        l_from = GDInstruction.jm_tintColor(__MODULE__.jm_s(this, 2))
        l_to = (if JR.call(__MODULE__.jm_p(this, 3), :jm_contains, ["RandomColor::"]), do: JR.call(JR.get(this, :util), :jm_Random, [JR.int32(0xffffff)]), else: GDInstruction.jm_tintColor(__MODULE__.jm_s(this, 3)))
        JR.rput(p_layer, :recolorizer, GDRecolorizer.jnew(JR.get(p_layer, :recolorizer), JR.get(this, :recolorImages), Rule.jnew(l_from, l_to, __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5), __MODULE__.jm_n(this, 6))))
    end)
  end


  def jm_withSliceSource(this, p_name, p_resource) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_resource) or is_nil(p_resource)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :sliceImages), :jm_put, [p_name, p_resource])
        throw({:jreturn, this})
    end)
  end

  def jm_withSliceSource(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withSliceSource, [this, a1, a2])


  def jm_sliceObjects(this, p_picked) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_factory = JR.call(JR.get(this, :namedObjects), :jm_get, [__MODULE__.jm_p(this, 2)])
        if (l_factory == nil) do
            throw({:jreturn, false})
        end
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
        if JR.call(JR.get(this, :selection), :jm_isEmpty, []) do
            throw({:jreturn, false})
        end
        l_source = JR.call(this, :jm_sourceLayer, [JR.get(this, :selection)])
        if ((l_source == nil) || !JR.call(l_source, :jm_isVisible, [])) do
            throw({:jreturn, false})
        end
        l_path = JR.call(JR.get(this, :sliceImages), :jm_get, [JR.get(JR.get(l_source, :gdObject), :name)])
        if ((l_path == nil) || (l_path == "")) do
            throw({:jreturn, false})
        end
        l_image = GDWorldImage.jm_load(l_path)
        l_width = JR.get(JR.get(l_source, :gdObject), :width)
        l_height = JR.get(JR.get(l_source, :gdObject), :height)
        l_columns = max(1, JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))))
        l_rows = max(1, JR.int32(JR.d2i(__MODULE__.jm_n(this, (if (__MODULE__.jm_p(this, 6) == ""), do: 4, else: 6)))))
        l_dx = max(1, JR.jroundf(JR.fdiv(JR.i2f(l_width), JR.i2f(l_columns))))
        l_dy = max(1, JR.jroundf(JR.fdiv(JR.i2f(l_height), JR.i2f(l_rows))))
        l_pixels = JR.anew((JR.call(l_image, :jm_getWidth, []) * JR.call(l_image, :jm_getHeight, [])), 0, "I")
        JR.call(l_image, :jm_getRGB, [l_pixels, 0, JR.call(l_image, :jm_getWidth, []), 0, 0, JR.call(l_image, :jm_getWidth, []), JR.call(l_image, :jm_getHeight, [])])
        l_surface = JR.afrom([GDWorldImage.jnew(MidpImage.jm_createRGBImage(JR.afrom([JR.int32(0xffffffff)]), 1, 1, true))])
        JR.lset(f, :created, false)
        JR.lset(f, :y, 0)
        JR.jfor(fn -> (JR.lget(f, :y) < l_height) end, fn -> JR.lset(f, :y, JR.int32(JR.lget(f, :y) + l_dy)) end, fn ->
            l_h = min(JR.int32(l_height - JR.lget(f, :y)), l_dy)
            l_scan = (JR.divide(((JR.int32(JR.lget(f, :y) + div(l_h, 2))) * JR.call(l_image, :jm_getHeight, [])), l_height) * JR.call(l_image, :jm_getWidth, []))
            JR.lset(f, :x, 0)
            JR.jfor(fn -> (JR.lget(f, :x) < l_width) end, fn -> JR.lset(f, :x, JR.int32(JR.lget(f, :x) + l_dx)) end, fn ->
                l_w = min(JR.int32(l_width - JR.lget(f, :x)), l_dx)
                l_pixel = JR.aget(l_pixels, JR.add(l_scan, JR.divide(((JR.int32(JR.lget(f, :x) + div(l_w, 2))) * JR.call(l_image, :jm_getWidth, [])), l_width)))
                if ((JR.ushr(l_pixel, 24)) == 0) do
                    throw(:jcontinue)
                end
                l_part = JR.call(l_factory, :jm_create, [JR.get(this, :state), JR.int32(JR.call(JR.get(l_source, :gdObject), :jm_X, []) + JR.lget(f, :x)), JR.int32(JR.call(JR.get(l_source, :gdObject), :jm_Y, []) + JR.lget(f, :y)), JR.get(JR.get(l_source, :gdObject), :gdLayerName)])
                JR.call(JR.get(l_part, :gdObject), :jm_updateSize, [l_w, l_h])
                JR.call(l_part, :jm_updateSize, [])
                JR.rput(l_part, :worldImage, l_surface)
                JR.rput(JR.get(l_part, :gdObject), :basicColor, JR.call(JR.get(this, :util), :jm_createTint, [l_pixel]))
                JR.call(l_part, :jm_setBasicColor, [JR.get(JR.get(l_part, :gdObject), :basicColor)])
                JR.call(JR.get(l_part, :linkedGDGameLayerList), :jm_add, [l_source])
                JR.call(JR.get(l_source, :linkedGDGameLayerList), :jm_add, [l_part])
                __MODULE__.jm_pick(this, p_picked, l_part)
                JR.lset(f, :created, true)
            end)
        end)
        throw({:jreturn, JR.lget(f, :created)})
    end)
  end


  def jm_withNamedObject(this, p_name, p_binding) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :namedObjects), :jm_put, [p_name, p_binding])
        throw({:jreturn, this})
    end)
  end

  def jm_withNamedObject(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withNamedObject, [this, a1, a2])


  def jm_withMaskAnchor(this, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :maskAnchorX, p_x)
        JR.put(this, :maskAnchorY, p_y)
        throw({:jreturn, this})
    end)
  end

  def jm_withMaskAnchor(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withMaskAnchor, [this, a1, a2])


  def jm_withCreateSource(this, p_context) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :createSource, p_context)
        throw({:jreturn, this})
    end)
  end


  def jm_withCollisionActionContext(this, p_context, p_secondOffset) when is_integer(p_secondOffset) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :collisionContext, p_context)
        JR.put(this, :collisionActionOffset, p_secondOffset)
        throw({:jreturn, this})
    end)
  end

  def jm_withCollisionActionContext(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withCollisionActionContext, [this, a1, a2])


  def jm_withCollisionTargets(this, p_node, p_context) when is_integer(p_node) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :targetCollision, p_node)
        JR.rput(this, :collisionContext, p_context)
        throw({:jreturn, this})
    end)
  end

  def jm_withCollisionTargets(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withCollisionTargets, [this, a1, a2])


  def jm_withChoices(this, p_name, p_bounds) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :choiceName, p_name)
        JR.rput(this, :choiceBounds, p_bounds)
        throw({:jreturn, this})
    end)
  end

  def jm_withChoices(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withChoices, [this, a1, a2])


  def jm_withDrawingStyle(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :drawingStyle, true)
        throw({:jreturn, this})
    end)
  end


  def jm_withSelectionBox(this, p_binding, p_color) when is_integer(p_color) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :selectionBoxes, JR.afrom([p_binding]))
        JR.put(this, :boxColor, p_color)
        throw({:jreturn, this})
    end)
  end

  def jm_withSelectionBox(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withSelectionBox, [this, a1, a2])


  def jm_gridCell(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_snap = (JR.get(this, :type) == "TileMapTools::SnapOnTile")
        l_remove = (JR.get(this, :type) == "TileMapTools::RemoveTileAtObject")
        l_cursorIndex = (if (l_snap || l_remove), do: 1, else: 3)
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, l_cursorIndex), JR.get(this, :selection)])
        l_maps = J.ArrayList.jnew()
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, JR.int32(l_cursorIndex + 1)), l_maps])
        if (JR.call(l_maps, :jm_isEmpty, []) || JR.call(JR.get(this, :selection), :jm_isEmpty, [])) do
            throw({:jreturn, false})
        end
        l_map = JR.call(l_maps, :jm_get, [0])
        l_cursor = JR.call(this, :jm_sourceLayer, [JR.get(this, :selection)])
        l_cell = JR.call(JR.get(l_map, :grid), :jm_at, [l_map, l_cursor])
        if l_snap do
            JR.call(JR.get(l_map, :grid), :jm_snap, [l_map, l_cursor, l_cell])
        else
            if l_remove do
            JR.call(JR.get(l_map, :grid), :jm_set, [l_map, l_cell, -1])
        else
            if (JR.get(this, :type) == "TileMapTools::TileIdAtObject") do
            throw({:jreturn, (JR.get(this, :inverted) != (((l_cell >= 0) && __MODULE__.jm_matches(this, JR.call(JR.get(l_map, :grid), :jm_id, [l_cell]), 1))))})
        else
            JR.call(JR.get(l_map, :grid), :jm_set, [l_map, l_cell, JR.int32(JR.d2i(__MODULE__.jm_adjusted(this, JR.call(JR.get(l_map, :grid), :jm_id, [l_cell]), 1)))])
        end
        end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_withMotionSetting(this, p_initial) when is_number(p_initial) do
    p_initial = p_initial * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :initialMotionSetting, p_initial)
        throw({:jreturn, this})
    end)
  end

  def jm_withMotionSetting(this, a1), do: JR.scall(GDInstructionOperands, :jm_withMotionSetting, [this, a1])


  def jm_withRoomView(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :roomView, true)
        throw({:jreturn, this})
    end)
  end


  def jm_withFloodTiles(this, p_tiles) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :floodTiles, JR.afrom([p_tiles]))
        throw({:jreturn, this})
    end)
  end


  def jm_withBubbleText(this, p_binding, p_initial) when (is_binary(p_initial) or is_nil(p_initial)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_count = JR.alength(JR.get(this, :bubbleText))
        l_labels = JR.anew(JR.int32(l_count + 1), nil)
        l_initialValues = JR.anew(JR.int32(l_count + 1), nil)
        JR.arraycopy(JR.get(this, :bubbleText), 0, l_labels, 0, l_count)
        JR.arraycopy(JR.get(this, :bubbleInitial), 0, l_initialValues, 0, l_count)
        JR.aset(l_labels, l_count, p_binding)
        JR.aset(l_initialValues, l_count, p_initial)
        JR.rput(this, :bubbleText, l_labels)
        JR.rput(this, :bubbleInitial, l_initialValues)
        throw({:jreturn, this})
    end)
  end

  def jm_withBubbleText(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withBubbleText, [this, a1, a2])


  def jm_withBubbleColor(this, p_background, p_tag) when (is_binary(p_background) or is_nil(p_background)) and (is_binary(p_tag) or is_nil(p_tag)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :bubble, GDChatBubble.jnew(p_background, p_tag))
        throw({:jreturn, this})
    end)
  end

  def jm_withBubbleColor(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withBubbleColor, [this, a1, a2])


  def jm_bubbleString(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_index >= JR.alength(JR.get(this, :bubbleText))) do
            throw({:jreturn, ""})
        end
        l_label = JR.aget(JR.get(this, :bubbleText), p_index)
        if (JR.call(JR.get(l_label, :instances), :jm_size, []) == 0) do
            JR.lset(f, :layer, JR.call(l_label, :jm_create, [JR.get(this, :state), 0, 0, __MODULE__.jm_s(this, 5)]))
            JR.call(JR.lget(f, :layer), :jm_setText, [JR.aget(JR.get(this, :bubbleInitial), p_index)])
        end
        JR.lset(f, :layer, JR.call(JR.get(l_label, :instances), :jm_get, [0]))
        if (p_index == 0) do
            JR.rput(JR.lget(f, :layer), :chatBubble, JR.get(this, :bubble))
        else
            JR.call(JR.get(this, :bubble), :jm_nameLayer, [JR.lget(f, :layer)])
            JR.call(JR.get(JR.lget(f, :layer), :gdObject), :jm_setX, [(-JR.get(JR.get(JR.lget(f, :layer), :gdObject), :width) - 32)])
            JR.call(JR.lget(f, :layer), :jm_updatePosition, [])
        end
        throw({:jreturn, JR.call(JR.lget(f, :layer), :jm_Text, [])})
    end)
  end

  def jm_bubbleString(this, a1), do: JR.scall(GDInstructionOperands, :jm_bubbleString, [this, a1])


  def jm_withSatellite(this, p_binding) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :creationBindings), :jm_add, [p_binding])
        throw({:jreturn, this})
    end)
  end


  def jm_withOrbit(this, p_quantity, p_speed, p_radiusX, p_radiusY, p_spin, p_offset, p_depth, p_fillGap) when is_number(p_quantity) and is_number(p_speed) and is_number(p_radiusX) and is_number(p_radiusY) and is_number(p_spin) and is_number(p_offset) and is_number(p_depth) and is_boolean(p_fillGap) do
    p_quantity = p_quantity * 1.0
    p_speed = p_speed * 1.0
    p_radiusX = p_radiusX * 1.0
    p_radiusY = p_radiusY * 1.0
    p_spin = p_spin * 1.0
    p_offset = p_offset * 1.0
    p_depth = p_depth * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_defaults = Orbit.jnew()
        JR.put(l_defaults, :quantity, p_quantity)
        JR.put(l_defaults, :speed, p_speed)
        JR.put(l_defaults, :radiusX, p_radiusX)
        JR.put(l_defaults, :radiusY, p_radiusY)
        JR.put(l_defaults, :spin, p_spin)
        JR.put(l_defaults, :angle, p_offset)
        JR.put(l_defaults, :depth, JR.int32(JR.d2i(p_depth)))
        JR.put(l_defaults, :fillGap, p_fillGap)
        JR.rput(this, :orbitDefaults, l_defaults)
        throw({:jreturn, this})
    end)
  end

  def jm_withOrbit(this, a1, a2, a3, a4, a5, a6, a7, a8), do: JR.scall(GDInstructionOperands, :jm_withOrbit, [this, a1, a2, a3, a4, a5, a6, a7, a8])


  def jm_orbit(this, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(JR.get(this, :state), :orbits), :jm_containsKey, [p_layer]) do
            JR.call(JR.get(JR.get(this, :state), :orbits), :jm_put, [p_layer, J.HashMap.jnew()])
        end
        l_behaviors = JR.call(JR.get(JR.get(this, :state), :orbits), :jm_get, [p_layer])
        l_name = __MODULE__.jm_p(this, 1)
        if !JR.call(l_behaviors, :jm_containsKey, [l_name]) do
            l_defaults = JR.get(this, :orbitDefaults)
            l_initial = Orbit.jnew()
            JR.put(l_initial, :quantity, JR.get(l_defaults, :quantity))
            JR.put(l_initial, :speed, JR.get(l_defaults, :speed))
            JR.put(l_initial, :radiusX, JR.get(l_defaults, :radiusX))
            JR.put(l_initial, :radiusY, JR.get(l_defaults, :radiusY))
            JR.put(l_initial, :spin, JR.get(l_defaults, :spin))
            JR.put(l_initial, :angle, JR.get(l_defaults, :angle))
            JR.put(l_initial, :depth, JR.get(l_defaults, :depth))
            JR.put(l_initial, :fillGap, JR.get(l_defaults, :fillGap))
            JR.call(l_behaviors, :jm_put, [l_name, l_initial])
        end
        l_orbit = JR.call(l_behaviors, :jm_get, [l_name])
        jswitch = JR.substring(JR.get(this, :type), JR.add(JR.call(JR.get(this, :type), :jm_lastIndexOf, ["::"]), 2))
        cond do
            jswitch == "SetRadiusX" ->
                JR.put(l_orbit, :radiusX, __MODULE__.jm_adjusted(this, JR.get(l_orbit, :radiusX), 2))
                nil
            jswitch == "SetRadiusY" ->
                JR.put(l_orbit, :radiusY, __MODULE__.jm_adjusted(this, JR.get(l_orbit, :radiusY), 2))
                nil
            jswitch == "SetQuantity" ->
                JR.put(l_orbit, :quantity, __MODULE__.jm_adjusted(this, JR.get(l_orbit, :quantity), 2))
                nil
            jswitch == "SetOrbitAngularSpeed" ->
                JR.put(l_orbit, :speed, __MODULE__.jm_adjusted(this, JR.get(l_orbit, :speed), 2))
                nil
            jswitch == "SetSpiningSpeed" ->
                JR.put(l_orbit, :spin, __MODULE__.jm_adjusted(this, JR.get(l_orbit, :spin), 2))
                nil
            jswitch == "AnimateOrbitingObjects" ->
                if !JR.call(JR.get(this, :creationBindings), :jm_isEmpty, []) do
                    JR.call(l_orbit, :jm_animate, [JR.get(this, :state), p_layer, JR.call(JR.get(this, :creationBindings), :jm_get, [0]), JR.call(JR.get(this, :util), :jm_TimeDelta, [])])
                end
                nil
            true ->
                throw({:jexception, JR.exception("IllegalArgumentException", JR.get(this, :type))})
        end
    end)
  end


  def jm_withJoystick(this, p_binding) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :creationBindings), :jm_add, [p_binding])
        throw({:jreturn, this})
    end)
  end


  def jm_withPoint(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pointOffsetX, p_x)
        JR.rput(this, :pointOffsetY, p_y)
        throw({:jreturn, this})
    end)
  end

  def jm_withPoint(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withPoint, [this, a1, a2])


  def jm_withInstanceFilters(this, p_outputNode, p_inputs) when is_integer(p_outputNode) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_outputNode >= 0) do
            JR.put(this, :resultNode, p_outputNode)
        end
        if (JR.alength(JR.get(this, :instanceFilters)) == 0) do
            JR.rput(this, :instanceFilters, p_inputs)
        else
            if (JR.alength(p_inputs) > 0) do
            l_combined = JR.anew(JR.int32(JR.alength(JR.get(this, :instanceFilters)) + JR.alength(p_inputs)), 0, "I")
            JR.arraycopy(JR.get(this, :instanceFilters), 0, l_combined, 0, JR.alength(JR.get(this, :instanceFilters)))
            JR.arraycopy(p_inputs, 0, l_combined, JR.alength(JR.get(this, :instanceFilters)), JR.alength(p_inputs))
            JR.rput(this, :instanceFilters, l_combined)
        end
        end
        throw({:jreturn, this})
    end)
  end

  def jm_withInstanceFilters(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withInstanceFilters, [this, a1, a2])


  def jm_withPositionFilter(this, p_target, p_horizontal, p_op, p_threshold, p_inverted) when (is_binary(p_target) or is_nil(p_target)) and is_boolean(p_horizontal) and (is_binary(p_op) or is_nil(p_op)) and (is_binary(p_threshold) or is_nil(p_threshold)) and is_boolean(p_inverted) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_addPositionFilter, [p_target, p_horizontal, p_op, p_threshold, p_inverted])
        throw({:jreturn, this})
    end)
  end

  def jm_withPositionFilter(this, a1, a2, a3, a4, a5), do: JR.scall(GDInstructionOperands, :jm_withPositionFilter, [this, a1, a2, a3, a4, a5])


  def jm_parameterCount(this) do
    _ = this
    JR.alength(JR.get(this, :parameters))
  end


  def jm_p(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_value = (if (p_index < JR.alength(JR.get(this, :parameters))), do: JR.aget(JR.get(this, :parameters), p_index), else: "")
        if ((l_value == "") && (p_index < JR.alength(JR.get(this, :behaviorDefaults)))) do
            throw({:jreturn, JR.aget(JR.get(this, :behaviorDefaults), p_index)})
        end
        throw({:jreturn, l_value})
    end)
  end

  def jm_p(this, a1), do: JR.scall(GDInstructionOperands, :jm_p, [this, a1])


  def jm_n(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(this, :jm_number, [__MODULE__.jm_p(this, p_index)])
  end

  def jm_n(this, a1), do: JR.scall(GDInstructionOperands, :jm_n, [this, a1])


  def jm_s(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_expression = __MODULE__.jm_p(this, p_index)
        if (((String.starts_with?(l_expression, "ObjectVarToJSON(") || String.starts_with?(l_expression, "this.gdUtil.ObjectVarToJSON("))) && String.ends_with?(l_expression, ")")) do
            l_comma = JR.index_of(l_expression, ?,)
            if (l_comma > 0) do
                l_source = JR.call(this, :jm_structurePath, [JR.substring(l_expression, JR.add(JR.index_of(l_expression, ?(), 1), l_comma)])
                l_path = JR.call(this, :jm_structurePath, [JR.substring(l_expression, JR.int32(l_comma + 1), JR.int32(JR.string_length(l_expression) - 1))])
                l_layers = J.ArrayList.jnew()
                JR.call(this, :jm_collect, [l_source, l_layers])
                if JR.call(l_layers, :jm_isEmpty, []) do
                    throw({:jreturn, ""})
                end
                l_anyType = JR.get(JR.call(this, :jm_sourceLayer, [l_layers]), :gdObject)
                if !JR.call(JR.get(this, :variables), :jm_has, [l_anyType, l_path]) do
                    throw({:jreturn, ""})
                end
                l_wrapper = JSONArray.jnew()
                JR.call(l_wrapper, :jm_put, [__MODULE__.jm_storageJson(this, JR.call(JR.get(this, :variables), :jm_get, [l_anyType, l_path]))])
                l_encoded = JR.call(l_wrapper, :jm_toString, [])
                throw({:jreturn, JR.substring(l_encoded, 1, JR.int32(JR.string_length(l_encoded) - 1))})
            end
        end
        throw({:jreturn, JR.call(this, :jm_text, [l_expression])})
    end)
  end

  def jm_s(this, a1), do: JR.scall(GDInstructionOperands, :jm_s, [this, a1])


  def jm_executeAwaited(this, p_continuation) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :state), :jm_request, [__MODULE__.jm_s(this, 0), __MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2), __MODULE__.jm_s(this, 3), __MODULE__.jm_p(this, 4), __MODULE__.jm_p(this, 5), p_continuation])
        throw({:jreturn, true})
    end)
  end


  def jm_execute(this) do
    _ = this
    __MODULE__.jm_execute(this, -1, GDInstruction.jstatic_NO_PICK())
  end


  def jm_executeIndex(this, p_index) when is_integer(p_index) do
    _ = this
    __MODULE__.jm_execute(this, p_index, GDInstruction.jstatic_NO_PICK())
  end

  def jm_executeIndex(this, a1), do: JR.scall(GDInstructionOperands, :jm_executeIndex, [this, a1])


  def jm_executePicked(this, p_picked) do
    _ = this
    __MODULE__.jm_execute(this, -1, p_picked)
  end


  def jm_executeLinkSource(this, p_picked, p_slot) when is_integer(p_slot) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((p_slot < 0) || (p_slot >= JR.alength(p_picked))) || (JR.aget(p_picked, p_slot) == nil)) || JR.call(JR.aget(p_picked, p_slot), :jm_isDestroyed, [])) do
            throw({:jreturn, false})
        end
        throw({:jreturn, __MODULE__.jm_execute(this, -1, JR.afrom([JR.aget(p_picked, p_slot)]))})
    end)
  end

  def jm_executeLinkSource(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_executeLinkSource, [this, a1, a2])


  def jm_linkCreated(this, p_created, p_source) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((((p_created == nil) || (p_source == nil)) || JR.call(p_created, :jm_isDestroyed, [])) || JR.call(p_source, :jm_isDestroyed, [])) do
            throw({:jreturn, false})
        end
        GDInstruction.jm_link(p_created, p_source)
        throw({:jreturn, true})
    end)
  end


  def jm_scaleCreatedText(this, p_created) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :context, GDInstruction.jstatic_NO_PICK())
        JR.call(JR.get(this, :selection), :jm_clear, [])
        JR.jforeach(p_created, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            if ((JR.lget(f, :layer) != nil) && !JR.call(JR.lget(f, :layer), :jm_isDestroyed, [])) do
                JR.call(JR.get(this, :selection), :jm_add, [JR.lget(f, :layer)])
            end
        end)
        JR.rput(this, :selected, 0)
        JR.jfor(fn -> (JR.get(this, :selected) < JR.call(JR.get(this, :selection), :jm_size, [])) end, fn -> JR.postinc(this, :selected, 1, :auto) end, fn ->
            __MODULE__.jm_change(this, JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)]))
        end)
        throw({:jreturn, !JR.call(JR.get(this, :selection), :jm_isEmpty, [])})
    end)
  end


  def jm_executeExtension(this, p_names, p_objects, p_ints, p_longs, p_floats) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :arguments), :jm_clear, [])
        l_first = (if ((JR.alength(p_names) > 0) && JR.call(JR.aget(p_names, 0), :jm_isEmpty, [])), do: 1, else: 0)
        if (JR.get(this, :type) == "BuiltinAsync::ResolveAsyncEventsFunction") do
            if ((((l_first == 1) && (p_objects != nil)) && (JR.alength(p_objects) > 0)) && JR.instance_of(JR.aget(p_objects, 0), J.Runnable)) do
                JR.call((JR.aget(p_objects, 0)), :jm_run, [])
            end
            throw({:jreturn, true})
        end
        (jloop_n102148 = fn jloop_n102148, l_i ->
          if (l_i < JR.alength(p_names)) do
            if (((p_objects != nil) && (l_i < JR.alength(p_objects))) && (JR.aget(p_objects, l_i) != nil)) do
                l_argument = JR.aget(p_objects, l_i)
                if ((JR.get(this, :type) == "CopyArgumentToVariable2") && JR.call(JR.class_name(l_argument), :jm_isArray, [])) do
                    l_length = Array.jm_getLength(l_argument)
                    l_copy = Array.jm_newInstance(JR.call(JR.class_name(l_argument), :jm_getComponentType, []), l_length)
                    JR.arraycopy(l_argument, 0, l_copy, 0, l_length)
                    JR.call(JR.get(this, :arguments), :jm_put, [JR.aget(p_names, l_i), l_copy])
                else
                    JR.call(JR.get(this, :arguments), :jm_put, [JR.aget(p_names, l_i), l_argument])
                end
            else
                if ((p_ints != nil) && (l_i < JR.alength(p_ints))) do
                JR.call(JR.get(this, :arguments), :jm_put, [JR.aget(p_names, l_i), JR.aget(p_ints, l_i)])
            else
                if ((p_floats != nil) && (l_i < JR.alength(p_floats))) do
                JR.call(JR.get(this, :arguments), :jm_put, [JR.aget(p_names, l_i), JR.aget(p_floats, l_i)])
            else
                if ((p_longs != nil) && (l_i < JR.alength(p_longs))) do
                JR.call(JR.get(this, :arguments), :jm_put, [JR.aget(p_names, l_i), JR.aget(p_longs, l_i)])
            end
            end
            end
            end
            jloop_n102148.(jloop_n102148, JR.int32(l_i + 1))
          end
        end
        jloop_n102148.(jloop_n102148, l_first))
        throw({:jreturn, __MODULE__.jm_execute(this)})
    end)
  end


  def jm_storagePicked(this, p_client, p_layers) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :context, p_layers)
        try do
            throw({:jreturn, __MODULE__.jm_storage(this, p_client)})
        after
            JR.rput(this, :context, GDInstruction.jstatic_NO_PICK())
        end
    end)
  end


  def jm_storageExists(this, p_client) do
    _ = this
    __MODULE__.jm_storagePicked(this, p_client, GDInstruction.jstatic_NO_PICK())
  end


  def jm_withSavedVariable(this, p_name, p_global) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_global) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :saveBindings) == GDInstruction.jstatic_NO_SAVE_BINDINGS()) do
            JR.rput(this, :saveBindings, Definition.jnew())
        end
        JR.call(JR.get(this, :saveBindings), :jm_variable, [p_name, p_global])
        throw({:jreturn, this})
    end)
  end

  def jm_withSavedVariable(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withSavedVariable, [this, a1, a2])


  def jm_withSavedSprite(this, p_name, p_factory, p_standard, p_profiles) when (is_binary(p_name) or is_nil(p_name)) and is_boolean(p_standard) and (is_binary(p_profiles) or is_nil(p_profiles)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :saveBindings) == GDInstruction.jstatic_NO_SAVE_BINDINGS()) do
            JR.rput(this, :saveBindings, Definition.jnew())
        end
        JR.call(JR.get(this, :saveBindings), :jm_anyType, [p_name, p_factory, p_standard, p_profiles])
        throw({:jreturn, this})
    end)
  end

  def jm_withSavedSprite(this, a1, a2, a3, a4), do: JR.scall(GDInstructionOperands, :jm_withSavedSprite, [this, a1, a2, a3, a4])


  def jm_storage(this, p_client) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (("SaveState::CreateGameSaveStateInStorage" == JR.get(this, :type)) || ("SaveState::RestoreGameSaveStateFromStorage" == JR.get(this, :type))) do
            JR.call(JR.get(JR.get(this, :state), :saves), :jm_run, [JR.get(this, :state), JR.get(this, :scene), JR.get(this, :game), JR.get(this, :saveBindings), __MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2), ("SaveState::CreateGameSaveStateInStorage" == JR.get(this, :type)), p_client])
            throw({:jreturn, true})
        end
        if ("DeleteFichier" == JR.get(this, :type)) do
            JR.call(JR.get(this, :state), :jm_deleteStorage, [__MODULE__.jm_s(this, 0), p_client])
            throw({:jreturn, true})
        end
        l_cache = (JR.get(this, :type) == "LoadFile")
        l_record = JR.call(JR.get(this, :state), :jm_load, [__MODULE__.jm_s(this, 0), p_client, l_cache])
        if ("GroupExists" == JR.get(this, :type)) do
            JR.lset(f, :current, l_record)
            JR.lset(f, :key, __MODULE__.jm_s(this, 1))
            JR.jwhile(fn -> !JR.call(JR.lget(f, :current), :jm_has, [JR.lget(f, :key)]) end, fn ->
                l_split = JR.index_of(JR.lget(f, :key), ?/)
                if (l_split < 0) do
                    throw({:jreturn, false})
                end
                l_group = JR.substring(JR.lget(f, :key), 0, l_split)
                if (!JR.call(JR.lget(f, :current), :jm_has, [l_group]) || !(JR.instance_of(JR.call(JR.lget(f, :current), :jm_get, [l_group]), JSONObject))) do
                    throw({:jreturn, false})
                end
                JR.lset(f, :current, JR.call(JR.lget(f, :current), :jm_getJSONObject, [l_group]))
                JR.lset(f, :key, JR.substring(JR.lget(f, :key), JR.int32(l_split + 1)))
            end)
            throw({:jreturn, true})
        end
        if ("EcrireFichierExp" == JR.get(this, :type)) do
            JR.call(JR.get(this, :state), :jm_storeValue, [__MODULE__.jm_s(this, 0), l_record, __MODULE__.jm_s(this, 1), __MODULE__.jm_n(this, 2), p_client])
            throw({:jreturn, true})
        end
        if ("EcrireFichierTxt" == JR.get(this, :type)) do
            l_text = __MODULE__.jm_p(this, 2)
            JR.lset(f, :serialized, nil)
            if (((String.starts_with?(l_text, "ToJSON(") || String.starts_with?(l_text, "this.gdUtil.ToJSON("))) && String.ends_with?(l_text, ")")) do
                l_path = JR.call(this, :jm_structurePath, [JR.substring(l_text, JR.add(JR.index_of(l_text, ?(), 1), JR.int32(JR.string_length(l_text) - 1))])
                JR.lset(f, :serialized, JR.call(__MODULE__.jm_storageJson(this, JR.call(JR.get(this, :variables), :jm_get, [JR.call(this, :jm_owner, [l_path]), l_path])), :jm_toString, []))
            else
                JR.lset(f, :serialized, __MODULE__.jm_s(this, 2))
            end
            JR.call(JR.get(this, :state), :jm_storeValue, [__MODULE__.jm_s(this, 0), l_record, __MODULE__.jm_s(this, 1), JR.lget(f, :serialized), p_client])
            throw({:jreturn, true})
        end
        throw({:jreturn, (l_cache || __MODULE__.jm_readNumber(this, l_record, __MODULE__.jm_s(this, 1)))})
    end)
  end


  def jm_storageJson(this, p_value) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (p_value == nil) do
            throw({:jreturn, 0})
        end
        if JR.instance_of(p_value, Map) do
            JR.lset(f, :fields, JSONObject.jnew())
            JR.jforeach(JR.call((p_value), :jm_entrySet, []), fn jitem -> JR.lset(f, :entry, jitem) end, fn ->
                JR.call(JR.lget(f, :fields), :jm_put, [JR.call(JR.call(JR.lget(f, :entry), :jm_getKey, []), :jm_toString, []), __MODULE__.jm_storageJson(this, JR.call(JR.lget(f, :entry), :jm_getValue, []))])
            end)
            throw({:jreturn, JR.lget(f, :fields)})
        end
        if JR.call(JR.class_name(p_value), :jm_isArray, []) do
            l_items = JSONArray.jnew()
            (jloop_n106448 = fn jloop_n106448, l_index ->
              if (l_index < Array.jm_getLength(p_value)) do
                JR.call(l_items, :jm_put, [__MODULE__.jm_storageJson(this, Array.jm_get(p_value, l_index))])
                jloop_n106448.(jloop_n106448, JR.int32(l_index + 1))
              end
            end
            jloop_n106448.(jloop_n106448, 0))
            throw({:jreturn, l_items})
        end
        if JR.instance_of(p_value, GDStructure) do
            JR.lset(f, :fields, JSONObject.jnew())
            JR.jforeach(JR.call(JR.class_name(p_value), :jm_getDeclaredFields, []), fn jitem -> JR.lset(f, :field, jitem) end, fn ->
                l_key = JR.call(JR.lget(f, :field), :jm_getName, [])
                if (((!Modifier.jm_isPublic(JR.call(JR.lget(f, :field), :jm_getModifiers, [])) || Modifier.jm_isStatic(JR.call(JR.lget(f, :field), :jm_getModifiers, []))) || JR.call(JR.lget(f, :field), :jm_isSynthetic, [])) || ((String.ends_with?(l_key, "Index") && JR.call(JR.get(this, :variables), :jm_has, [p_value, JR.substring(l_key, 0, JR.int32(JR.string_length(l_key) - 5))])))) do
                    throw(:jcontinue)
                end
                if (!String.ends_with?(l_key, "JSONObject") && !String.ends_with?(l_key, "JSONArray")) do
                    JR.call(JR.lget(f, :fields), :jm_put, [l_key, __MODULE__.jm_storageJson(this, JR.call(JR.lget(f, :field), :jm_get, [p_value]))])
                end
            end)
            JR.jforeach(JR.call(JR.get(this, :variables), :jm_structureKeys, [p_value, JR.anew(0, nil)]), fn jitem -> JR.lset(f, :member, jitem) end, fn ->
                if !JR.call(JR.lget(f, :fields), :jm_has, [JR.lget(f, :member)]) do
                    JR.call(JR.lget(f, :fields), :jm_put, [JR.lget(f, :member), __MODULE__.jm_storageJson(this, JR.call(JR.get(this, :variables), :jm_get, [p_value, JR.lget(f, :member)]))])
                end
            end)
            throw({:jreturn, JR.lget(f, :fields)})
        end
        throw({:jreturn, p_value})
    end)
  end


  def jm_readNumber(this, p_record, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :current, p_record)
        JR.lset(f, :key, p_path)
        JR.jwhile(fn -> !JR.call(JR.lget(f, :current), :jm_has, [JR.lget(f, :key)]) end, fn ->
            l_slash = JR.index_of(JR.lget(f, :key), ?/)
            if (l_slash < 0) do
                throw({:jreturn, false})
            end
            l_segment = JR.substring(JR.lget(f, :key), 0, l_slash)
            if (!JR.call(JR.lget(f, :current), :jm_has, [l_segment]) || !(JR.instance_of(JR.call(JR.lget(f, :current), :jm_get, [l_segment]), JSONObject))) do
                throw({:jreturn, false})
            end
            JR.lset(f, :current, JR.call(JR.lget(f, :current), :jm_getJSONObject, [l_segment]))
            JR.lset(f, :key, JR.substring(JR.lget(f, :key), JR.int32(l_slash + 1)))
        end)
        if JR.instance_of(JR.call(JR.lget(f, :current), :jm_get, [JR.lget(f, :key)]), JSONObject) do
            JR.lset(f, :current, JR.call(JR.lget(f, :current), :jm_getJSONObject, [JR.lget(f, :key)]))
            JR.lset(f, :key, "value")
            if !JR.call(JR.lget(f, :current), :jm_has, [JR.lget(f, :key)]) do
                throw({:jreturn, false})
            end
        end
        l_value = JR.call(JR.lget(f, :current), :jm_get, [JR.lget(f, :key)])
        if (("ReadStringFromStorage" == JR.get(this, :type)) || ("LireFichierTxt" == JR.get(this, :type))) do
            JR.call(JR.get(this, :variables), :jm_set, [JR.call(this, :jm_owner, [__MODULE__.jm_p(this, 3)]), __MODULE__.jm_p(this, 3), JR.call(l_value, :jm_toString, [])])
            throw({:jreturn, true})
        end
        if (!(JR.instance_of(l_value, Number)) && !(JR.instance_of(l_value, String))) do
            throw({:jreturn, false})
        end
        JR.lset(f, :number, 0.0)
        try do
            JR.lset(f, :number, String.to_float(String.trim(JR.call(l_value, :jm_toString, []))))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "NumberFormatException", J.NumberFormatException) ->
                        JR.lset(f, :invalid, jexception)
            throw({:jreturn, false})
                    true -> throw({:jexception, jexception})
                end
        end
        if (J.Double.jm_isNaN(JR.lget(f, :number)) || J.Double.jm_isInfinite(JR.lget(f, :number))) do
            throw({:jreturn, false})
        end
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), __MODULE__.jm_p(this, 3), JR.lget(f, :number)])
        throw({:jreturn, true})
    end)
  end

  def jm_readNumber(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_readNumber, [this, a1, a2])


  def jm_copyValue(p_source) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        if JR.instance_of(p_source, Map) do
            l_result = J.HashMap.jnew()
            l_values = p_source
            JR.jforeach(JR.call(l_values, :jm_keySet, []), fn jitem -> JR.lset(f, :key, jitem) end, fn ->
                JR.call(l_result, :jm_put, [JR.call(JR.lget(f, :key), :jm_toString, []), GDInstruction.jm_copyValue(JR.call(l_values, :jm_get, [JR.lget(f, :key)]))])
            end)
            throw({:jreturn, l_result})
        end
        if JR.instance_of(p_source, J.ArrayList) do
            JR.lset(f, :copy, J.ArrayList.jnew())
            JR.jforeach(p_source, fn jitem -> JR.lset(f, :child, jitem) end, fn ->
                JR.call(JR.lget(f, :copy), :jm_add, [GDInstruction.jm_copyValue(JR.lget(f, :child))])
            end)
            throw({:jreturn, JR.lget(f, :copy)})
        end
        if JR.call(JR.class_name(p_source), :jm_isArray, []) do
            l_length = Array.jm_getLength(p_source)
            l_component = JR.call(JR.class_name(p_source), :jm_getComponentType, [])
            JR.lset(f, :copy, Array.jm_newInstance(l_component, l_length))
            if JR.call(l_component, :jm_isPrimitive, []) do
                JR.arraycopy(p_source, 0, JR.lget(f, :copy), 0, l_length)
            else
                (jloop_n109613 = fn jloop_n109613, l_i ->
                  if (l_i < l_length) do
                    JR.lset(f, :child, Array.jm_get(p_source, l_i))
                    if (JR.lget(f, :child) != nil) do
                        Array.jm_set(JR.lget(f, :copy), l_i, GDInstruction.jm_copyValue(JR.lget(f, :child)))
                    end
                    jloop_n109613.(jloop_n109613, JR.int32(l_i + 1))
                  end
                end
                jloop_n109613.(jloop_n109613, 0))
            end
            throw({:jreturn, JR.lget(f, :copy)})
        end
        throw({:jreturn, p_source})
    end)
  end


  def jm_copyToArgument(this, p_argument, p_source) when (is_binary(p_argument) or is_nil(p_argument)) and (is_binary(p_source) or is_nil(p_source)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_target = JR.call(JR.get(this, :arguments), :jm_get, [GDInstructionOperands.jm_unquote(p_argument)])
        if (l_target == nil) do
            throw({:jreturn, false})
        end
        l_owner = (if (JR.get(this, :type) == "CopyVariableToArgument"), do: JR.get(this, :scene), else: JR.call(this, :jm_owner, [p_source]))
        if !JR.call(JR.get(this, :variables), :jm_has, [l_owner, p_source]) do
            throw({:jreturn, false})
        end
        l_copy = GDInstruction.jm_copyValue(JR.call(JR.get(this, :variables), :jm_get, [l_owner, p_source]))
        if JR.instance_of(l_target, String) do
            l_path = l_target
            JR.call(JR.get(this, :variables), :jm_set, [JR.call(this, :jm_owner, [l_path]), l_path, l_copy])
            throw({:jreturn, true})
        end
        if (JR.instance_of(l_target, Map) && JR.instance_of(l_copy, Map)) do
            JR.lset(f, :destination, l_target)
            JR.call(JR.lget(f, :destination), :jm_clear, [])
            JR.call(JR.lget(f, :destination), :jm_putAll, [l_copy])
            throw({:jreturn, true})
        end
        if (JR.instance_of(l_target, J.ArrayList) && JR.instance_of(l_copy, J.ArrayList)) do
            JR.lset(f, :destination, l_target)
            JR.call(JR.lget(f, :destination), :jm_clear, [])
            JR.call(JR.lget(f, :destination), :jm_addAll, [l_copy])
            throw({:jreturn, true})
        end
        if (((JR.class_name(l_target) == JR.class_name(l_copy)) && JR.call(JR.class_name(l_target), :jm_isArray, [])) && (Array.jm_getLength(l_target) == Array.jm_getLength(l_copy))) do
            JR.arraycopy(l_copy, 0, l_target, 0, Array.jm_getLength(l_copy))
            throw({:jreturn, true})
        end
        throw({:jreturn, false})
    end)
  end

  def jm_copyToArgument(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_copyToArgument, [this, a1, a2])


  def jm_adjusted(this, p_original) when is_number(p_original) do
    p_original = p_original * 1.0
    _ = this
    __MODULE__.jm_adjusted(this, p_original, 2)
  end

  def jm_adjusted(this, a1), do: JR.scall(GDInstructionOperands, :jm_adjusted, [this, a1])


  def jm_adjusted(this, p_original, p_operator) when is_number(p_original) and is_integer(p_operator) do
    p_original = p_original * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_delta = __MODULE__.jm_n(this, JR.int32(p_operator + 1))
        jswitch = __MODULE__.jm_p(this, p_operator)
        cond do
            jswitch == "+" ->
                throw({:jreturn, (p_original + l_delta)})
            jswitch == "-" ->
                throw({:jreturn, (p_original - l_delta)})
            jswitch == "*" ->
                throw({:jreturn, (p_original * l_delta)})
            jswitch == "/" ->
                throw({:jreturn, (if (l_delta == 0.0), do: p_original, else: JR.fdiv(p_original, l_delta))})
            jswitch == "=" ->
                throw({:jreturn, l_delta})
            true ->
                throw({:jexception, JR.exception("IllegalArgumentException", "Audio operator " <> JR.str(__MODULE__.jm_p(this, p_operator)))})
        end
    end)
  end

  def jm_adjusted(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_adjusted, [this, a1, a2])


  def jm_adjustAudioChannel(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_index = JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))
        l_channel = JR.call(((if ((("ModPlayingOffsetSoundChannel" == JR.get(this, :type)) || ("SetSoundChannelPitch" == JR.get(this, :type))) || ("SetSoundChannelVolume" == JR.get(this, :type))), do: JR.get(JR.get(this, :game), :soundChannels), else: JR.get(JR.get(this, :game), :musicChannels))), :jm_get, [l_index])
        if (l_channel == nil) do
            throw({:jreturn, false})
        end
        if (("ModPitchMusicChannel" == JR.get(this, :type)) || ("SetSoundChannelPitch" == JR.get(this, :type))) do
            GDGlobals.jm_applyPitch(JR.get(l_channel, :player), __MODULE__.jm_adjusted(this, GDGlobals.jm_pitch(l_channel)))
        else
            if String.starts_with?(JR.get(this, :type), "ModPlayingOffset") do
            l_position = __MODULE__.jm_adjusted(this, (JR.call(JR.get(l_channel, :player), :jm_getMediaTime, []) / 1000000.0))
            JR.call(JR.get(l_channel, :player), :jm_setMediaTime, [((max(0, l_position) * 1000000))])
        else
            l_music = l_channel
            l_volume = max(0, min(100, __MODULE__.jm_adjusted(this, ((JR.get(l_music, :volume) * 1.0) + JR.get(l_music, :volumeFraction)))))
            l_rounded = JR.int32(JR.jround(l_volume))
            if (l_rounded != JR.get(l_music, :volume)) do
                JR.call(l_music, :jm_setVolume, [l_rounded])
            end
            JR.put(l_music, :volume, l_rounded)
            JR.put(l_music, :volumeFraction, (l_volume - (l_rounded * 1.0)))
        end
        end
        throw({:jreturn, true})
    end)
  end


  def jm_toggle(this, p_owner, p_path) when (is_binary(p_path) or is_nil(p_path)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :variables), :jm_set, [p_owner, p_path, !JR.call(true, :jm_equals, [JR.call(JR.get(this, :variables), :jm_get, [p_owner, p_path])])])
    end)
  end

  def jm_toggle(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_toggle, [this, a1, a2])


  def jm_matches(this, p_left, p_op) when is_number(p_left) and is_integer(p_op) do
    p_left = p_left * 1.0
    _ = this
    GDInstructionOperands.jm_compare(p_left, __MODULE__.jm_p(this, p_op), __MODULE__.jm_n(this, JR.int32(p_op + 1)))
  end

  def jm_matches(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_matches, [this, a1, a2])


  def jm_readStructure(this, p_destination, p_source) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.call(p_source, :jm_keysAsArray, []), fn jitem -> JR.lset(f, :key, jitem) end, fn ->
            l_child = JR.call(JR.lget(f, :key), :jm_toString, [])
            l_value = JR.call(p_source, :jm_get, [l_child])
            if (JR.instance_of(l_value, JSONObject) && JR.call(JR.get(this, :variables), :jm_has, [p_destination, l_child])) do
                l_nested = JR.call(JR.get(this, :variables), :jm_get, [p_destination, l_child])
                if ((!(JR.instance_of(l_nested, String)) && !(JR.instance_of(l_nested, Number))) && !(JR.instance_of(l_nested, J.Boolean))) do
                    __MODULE__.jm_readStructure(this, l_nested, l_value)
                    throw(:jcontinue)
                end
            end
            JR.call(JR.get(this, :variables), :jm_set, [p_destination, l_child, __MODULE__.jm_jsonValue(this, l_value)])
        end)
    end)
  end


  def jm_jsonValue(this, p_item) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (p_item == JSONObject.jstatic_NULL()) do
            throw({:jreturn, ""})
        end
        if JR.instance_of(p_item, JSONObject) do
            l_structure = J.HashMap.jnew()
            __MODULE__.jm_readStructure(this, l_structure, p_item)
            throw({:jreturn, l_structure})
        end
        if JR.instance_of(p_item, JSONArray) do
            l_array = p_item
            l_values = JR.anew(JR.call(l_array, :jm_length, []), nil)
            (jloop_n114262 = fn jloop_n114262, l_i ->
              if (l_i < JR.call(l_array, :jm_length, [])) do
                JR.aset(l_values, l_i, __MODULE__.jm_jsonValue(this, JR.call(l_array, :jm_get, [l_i])))
                jloop_n114262.(jloop_n114262, JR.int32(l_i + 1))
              end
            end
            jloop_n114262.(jloop_n114262, 0))
            throw({:jreturn, l_values})
        end
        throw({:jreturn, p_item})
    end)
  end


  def jm_followGroup(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
        if JR.call(JR.get(this, :selection), :jm_isEmpty, []) do
            throw({:jreturn, false})
        end
        l_layerName = JR.get(JR.get(JR.call(JR.get(this, :selection), :jm_get, [0]), :gdObject), :gdLayerName)
        JR.lset(f, :left, J.Double.jstatic_POSITIVE_INFINITY())
        JR.lset(f, :top, J.Double.jstatic_POSITIVE_INFINITY())
        JR.lset(f, :right, J.Double.jstatic_NEGATIVE_INFINITY())
        JR.lset(f, :bottom, J.Double.jstatic_NEGATIVE_INFINITY())
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            if JR.call(JR.lget(f, :layer), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            l_anyType = JR.get(JR.lget(f, :layer), :gdObject)
            JR.lset(f, :left, min(JR.lget(f, :left), GDInstructionOperands.jm_property(l_anyType, "BoundingBoxLeft")))
            JR.lset(f, :top, min(JR.lget(f, :top), GDInstructionOperands.jm_property(l_anyType, "BoundingBoxTop")))
            JR.lset(f, :right, max(JR.lget(f, :right), GDInstructionOperands.jm_property(l_anyType, "BoundingBoxRight")))
            JR.lset(f, :bottom, max(JR.lget(f, :bottom), GDInstructionOperands.jm_property(l_anyType, "BoundingBoxBottom")))
        end)
        if !J.Double.jm_isFinite(JR.lget(f, :left)) do
            throw({:jreturn, false})
        end
        l_width = ((JR.lget(f, :right) - JR.lget(f, :left)) + (2.0 * __MODULE__.jm_n(this, 2)))
        l_height = ((JR.lget(f, :bottom) - JR.lget(f, :top)) + (2.0 * __MODULE__.jm_n(this, 3)))
        l_wrapper = (JR.get(this, :type) == "FollowObjectsWithCamera::FollowObjectsWithCamera")
        l_maximum = __MODULE__.jm_n(this, (if l_wrapper, do: 5, else: 4))
        l_speed = __MODULE__.jm_n(this, (if l_wrapper, do: 8, else: 5))
        l_ratio = (if (l_speed > 0.0), do: l_speed, else: 0.05)
        l_screenWidth = JR.call(JR.get(this, :util), :jm_SceneWindowWidth, [])
        l_screenHeight = JR.call(JR.get(this, :util), :jm_SceneWindowHeight, [])
        l_targetZoom = min((if (l_maximum == 0.0), do: (1 * 1.0), else: l_maximum), min(JR.divide(l_screenWidth, max(1, l_width)), JR.divide(l_screenHeight, max(1, l_height))))
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), "__FollowObjects.CameraWidth", l_width])
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), "__FollowObjects.CameraHeight", l_height])
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), "__FollowObjects.CameraZoom", l_targetZoom])
        JR.call(JR.get(this, :state), :jm_easeView, [l_layerName, ((((JR.lget(f, :left) + JR.lget(f, :right)) - (l_screenWidth * 1.0))) / 2.0), ((((JR.lget(f, :top) + JR.lget(f, :bottom)) - (l_screenHeight * 1.0))) / 2.0), l_targetZoom, l_ratio])
        throw({:jreturn, true})
    end)
  end


  def jm_copyView(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_source = __MODULE__.jm_s(this, 1)
        l_destination = __MODULE__.jm_s(this, 3)
        l_left = (if __MODULE__.jm_copySetting(this, 5), do: JR.call(JR.get(this, :state), :jm_cameraLeft, [l_source]), else: JR.call(JR.get(this, :state), :jm_cameraLeft, [l_destination]))
        l_top = (if __MODULE__.jm_copySetting(this, 6), do: JR.call(JR.get(this, :state), :jm_cameraTop, [l_source]), else: JR.call(JR.get(this, :state), :jm_cameraTop, [l_destination]))
        JR.call(JR.get(this, :state), :jm_centerWorldView, [l_destination, l_left, l_top])
        if __MODULE__.jm_copySetting(this, 7) do
            JR.call(JR.get(this, :state), :jm_setCameraZoom, [l_destination, JR.call(JR.get(this, :state), :jm_cameraZoom, [l_source])])
        end
        if __MODULE__.jm_copySetting(this, 8) do
            JR.call(JR.get(JR.get(this, :state), :cameraAngles), :jm_put, [l_destination, JR.call(JR.get(JR.get(this, :state), :cameraAngles), :jm_getOrDefault, [l_source, 0.0])])
        end
        throw({:jreturn, true})
    end)
  end


  def jm_copySetting(this, p_index) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_flag = __MODULE__.jm_p(this, p_index)
        throw({:jreturn, ((((l_flag == "") || JR.call("yes", :jm_equalsIgnoreCase, [l_flag])) || JR.call("true", :jm_equalsIgnoreCase, [l_flag])) || JR.call("oui", :jm_equalsIgnoreCase, [l_flag]))})
    end)
  end

  def jm_copySetting(this, a1), do: JR.scall(GDInstructionOperands, :jm_copySetting, [this, a1])


  def jm_travel(this, p_index, p_picked) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
        if JR.call(JR.get(this, :selection), :jm_isEmpty, []) do
            throw({:jreturn, false})
        end
        JR.rput(this, :selected, 0)
        JR.jfor(fn -> (JR.get(this, :selected) < JR.call(JR.get(this, :selection), :jm_size, [])) end, fn -> JR.postinc(this, :selected, 1, :auto) end, fn ->
            l_actor = JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)])
            if ((p_index >= 0) && (p_index != JR.get(this, :selected))) do
                throw(:jcontinue)
            end
            if ((JR.alength(p_picked) > 0) && (l_actor != __MODULE__.jm_sourceLayerForTravel(this, p_picked))) do
                throw(:jcontinue)
            end
            if ((JR.call(JR.get(JR.get(this, :state), :paths), :jm_speed, [l_actor]) > 0.0) || JR.call(JR.get(JR.get(this, :state), :paths), :jm_found, [l_actor])) do
                throw(:jcontinue)
            end
            l_minimum = JR.int32(abs(__MODULE__.jm_n(this, 3)))
            l_maximum = JR.int32(abs(__MODULE__.jm_n(this, 4)))
            l_distance = JR.call(JR.get(this, :util), :jm_RandomInRange, [(if (l_minimum == 0), do: 100, else: l_minimum), (if (l_maximum == 0), do: 200, else: l_maximum)])
            l_spread = JR.int32(JR.d2i(((180.0 * ((1.0 - __MODULE__.jm_n(this, 6)))))))
            l_direction = (((__MODULE__.jm_n(this, 5) + (JR.call(JR.get(this, :util), :jm_RandomInRange, [JR.int32(-l_spread), l_spread]) * 1.0))) * (:math.pi() / 180.0))
            JR.call(JR.get(JR.get(this, :state), :paths), :jm_destination, [l_actor, JR.add(JR.call(l_actor, :jm_getXP, []), JR.int32(JR.jround(((l_distance * 1.0) * :math.cos(l_direction))))), JR.add(JR.call(l_actor, :jm_getYP, []), JR.int32(JR.jround(((l_distance * 1.0) * :math.sin(l_direction)))))])
        end)
        throw({:jreturn, true})
    end)
  end

  def jm_travel(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_travel, [this, a1, a2])


  def jm_sourceLayerForTravel(this, p_picked) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(p_picked, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            if ((JR.lget(f, :layer) != nil) && JR.call(JR.get(this, :selection), :jm_contains, [JR.lget(f, :layer)])) do
                throw({:jreturn, JR.lget(f, :layer)})
            end
        end)
        throw({:jreturn, JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)])})
    end)
  end


  def jm_withSceneCondition(this, p_node, p_count) when is_integer(p_count) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :behaviorExpressions), :jm_put, [JR.get(this, :type), p_node])
        JR.put(this, :sceneConditionArguments, p_count)
        throw({:jreturn, this})
    end)
  end

  def jm_withSceneCondition(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withSceneCondition, [this, a1, a2])


  def jm_evaluateSceneCondition(this, p_index, p_picked) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_node = JR.call(JR.get(this, :behaviorExpressions), :jm_get, [JR.get(this, :type)])
        if (JR.get(this, :sceneConditionArguments) == 0) do
            JR.call(l_node, :jm_processExtensionParams, [JR.anew(1, nil), JR.anew(1, 0, "I"), JR.anew(1, 0, "J"), JR.anew(1, 0.0, "F")])
            throw({:jreturn, (JR.get(this, :inverted) != JR.call(true, :jm_equals, [JR.call(l_node, :jm_getReturnValue, [])]))})
        end
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.call(JR.get(this, :selection), :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
            l_layer = JR.call(JR.get(this, :selection), :jm_get, [JR.lget(f, :i)])
            if ((p_index >= 0) && (p_index != JR.lget(f, :i))) do
                throw(:jcontinue)
            end
            if ((JR.alength(p_picked) > 0) && (JR.call(this, :jm_sourceLayer, [JR.get(this, :selection)]) != l_layer)) do
                throw(:jcontinue)
            end
            JR.call(l_node, :jm_processExtensionParams, [JR.afrom(["", l_layer]), JR.anew(2, 0, "I"), JR.anew(2, 0, "J"), JR.anew(2, 0.0, "F")])
            if JR.call(true, :jm_equals, [JR.call(l_node, :jm_getReturnValue, [])]) do
                throw({:jreturn, !JR.get(this, :inverted)})
            end
        end)
        throw({:jreturn, JR.get(this, :inverted)})
    end)
  end

  def jm_evaluateSceneCondition(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_evaluateSceneCondition, [this, a1, a2])


  def jm_withSettingsClient(this, p_client) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(JR.get(this, :state), :dialogs), :jm_bind, [p_client])
        throw({:jreturn, this})
    end)
  end


  def jm_withFloatingLabel(this, p_distance, p_seconds) when is_number(p_distance) and is_number(p_seconds) do
    p_distance = p_distance * 1.0
    p_seconds = p_seconds * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :noticeDistance, p_distance)
        JR.put(this, :noticeSeconds, p_seconds)
        throw({:jreturn, this})
    end)
  end

  def jm_withFloatingLabel(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withFloatingLabel, [this, a1, a2])


  def jm_afterDirectoryCreation(this, p_result) when (is_binary(p_result) or is_nil(p_result)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :directoryResult, p_result)
        throw({:jreturn, this})
    end)
  end

  def jm_afterDirectoryCreation(this, a1), do: JR.scall(GDInstructionOperands, :jm_afterDirectoryCreation, [this, a1])


  def jm_transition(this, p_start) when is_boolean(p_start) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
        JR.lset(f, :matched, false)
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            if JR.call(JR.lget(f, :layer), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            if !p_start do
                JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), ((JR.alength(JR.get(JR.lget(f, :layer), :transition)) != 0) && JR.call(JR.aget(JR.get(JR.lget(f, :layer), :transition), 0), :jm_ended, []))))
            else
                if ((JR.alength(JR.get(JR.lget(f, :layer), :transition)) == 0) || JR.call(JR.aget(JR.get(JR.lget(f, :layer), :transition), 0), :jm_ended, [])) do
                l_color = __MODULE__.jm_s(this, 2)
                JR.rput(JR.lget(f, :layer), :transition, JR.afrom([GDFlashTransition.jnew(JR.get(this, :state), (if (l_color == ""), do: 0, else: GDRichText.jm_rgb(l_color)), __MODULE__.jm_n(this, 3), __MODULE__.jm_s(this, 4), __MODULE__.jm_s(this, 5), (if (__MODULE__.jm_p(this, 6) == ""), do: 255, else: JR.int32(JR.d2i(__MODULE__.jm_n(this, 6)))))]))
                JR.lset(f, :matched, true)
            end
            end
        end)
        throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :matched))})
    end)
  end

  def jm_transition(this, a1), do: JR.scall(GDInstructionOperands, :jm_transition, [this, a1])


  def jm_dialogueBox(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
        l_operation = JR.substring(JR.get(this, :type), JR.add(JR.call(JR.get(this, :type), :jm_lastIndexOf, ["::"]), 2))
        l_frame = JR.call(JR.get(this, :state), :jm_frameIndex, [])
        JR.lset(f, :matches, false)
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            l_box = JR.get(JR.lget(f, :layer), :dialogueBox)
            if (l_box == GDDialogueBox.jstatic_EMPTY()) do
                throw(:jcontinue)
            end
            JR.call(l_box, :jm_input, [JR.get(this, :state), JR.lget(f, :layer)])
            jswitch = l_operation
            cond do
                jswitch == "IsOpen" ->
                    JR.lset(f, :matches, JR.bit_or(JR.lget(f, :matches), JR.call(l_box, :jm_isOpen, [])))
                    throw(:jcontinue)
                jswitch == "IsTyping" ->
                    JR.lset(f, :matches, JR.bit_or(JR.lget(f, :matches), JR.call(l_box, :jm_typing, [])))
                    throw(:jcontinue)
                jswitch == "IsWaitingForChoice" ->
                    JR.lset(f, :matches, JR.bit_or(JR.lget(f, :matches), JR.call(l_box, :jm_waiting, [])))
                    throw(:jcontinue)
                jswitch == "WasFinished" ->
                    JR.lset(f, :matches, JR.bit_or(JR.lget(f, :matches), JR.call(l_box, :jm_finished, [l_frame])))
                    throw(:jcontinue)
                jswitch == "HasJustAdvanced" ->
                    JR.lset(f, :matches, JR.bit_or(JR.lget(f, :matches), JR.call(l_box, :jm_advanced, [l_frame])))
                    throw(:jcontinue)
                jswitch == "WasTypedCharacter" ->
                    JR.lset(f, :matches, JR.bit_or(JR.lget(f, :matches), JR.call(l_box, :jm_typed, [l_frame])))
                    throw(:jcontinue)
                jswitch == "WasChoicePicked" ->
                    JR.lset(f, :matches, JR.bit_or(JR.lget(f, :matches), JR.call(l_box, :jm_chose, [l_frame])))
                    throw(:jcontinue)
                jswitch == "IsChoicePicked" ->
                    JR.lset(f, :matches, JR.bit_or(JR.lget(f, :matches), (JR.call(l_box, :jm_chose, [l_frame]) && JR.call(JR.call(l_box, :jm_picked, [l_frame]), :jm_equals, [__MODULE__.jm_s(this, 1)]))))
                    throw(:jcontinue)
                jswitch == "Open" ->
                    JR.call(l_box, :jm_open, [JR.get(this, :state)])
                    nil
                jswitch == "Close" ->
                    JR.call(l_box, :jm_close, [JR.get(this, :state)])
                    nil
                jswitch == "Clear" ->
                    JR.call(l_box, :jm_clear, [])
                    nil
                jswitch == "SkipTyping" ->
                    JR.call(l_box, :jm_skip, [])
                    nil
                jswitch == "Advance" ->
                    JR.call(l_box, :jm_advance, [JR.get(this, :state)])
                    nil
                jswitch == "AddLine" or jswitch == "ShowLine" ->
                    JR.call(l_box, :jm_addLine, [JR.get(this, :state), __MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2), __MODULE__.jm_s(this, 3), (l_operation == "ShowLine")])
                    nil
                jswitch == "AddChoice" ->
                    JR.call(l_box, :jm_addChoice, [__MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2)])
                    nil
                jswitch == "SetTypingSpeed" ->
                    JR.call(l_box, :jm_setSpeed, [__MODULE__.jm_n(this, 1)])
                    nil
                jswitch == "SetShouldPauseGame" ->
                    JR.call(l_box, :jm_setPause, [JR.get(this, :state), (JR.call("yes", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 1)]) || (__MODULE__.jm_p(this, 1) == "true"))])
                    nil
                jswitch == "SetShouldShowPortrait" ->
                    JR.call(l_box, :jm_setPortrait, [(JR.call("yes", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 1)]) || (__MODULE__.jm_p(this, 1) == "true"))])
                    nil
                true ->
                    throw({:jreturn, false})
            end
            JR.lset(f, :matches, true)
        end)
        throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :matches))})
    end)
  end


  def jm_withGamepadTester(this, p_controls, p_width, p_height, p_sceneWidth, p_sceneHeight) when is_integer(p_width) and is_integer(p_height) and is_integer(p_sceneWidth) and is_integer(p_sceneHeight) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :testerControls, p_controls)
        JR.put(this, :testerWidth, p_width)
        JR.put(this, :testerHeight, p_height)
        JR.put(this, :testerSceneWidth, p_sceneWidth)
        JR.put(this, :testerSceneHeight, p_sceneHeight)
        throw({:jreturn, this})
    end)
  end

  def jm_withGamepadTester(this, a1, a2, a3, a4, a5), do: JR.scall(GDInstructionOperands, :jm_withGamepadTester, [this, a1, a2, a3, a4, a5])


  def jm_weaponHud(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
        l_operation = JR.substring(JR.get(this, :type), JR.add(JR.call(JR.get(this, :type), :jm_lastIndexOf, ["::"]), 2))
        JR.lset(f, :matched, false)
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            l_hud = JR.get(JR.lget(f, :layer), :weaponHud)
            if (l_hud == GDWeaponHud.jstatic_EMPTY()) do
                throw(:jcontinue)
            end
            jswitch = l_operation
            cond do
                jswitch == "WasWeaponChanged" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), JR.call(l_hud, :jm_changed, [JR.get(this, :state), JR.lget(f, :layer)])))
                    throw(:jcontinue)
                jswitch == "SetSlot" ->
                    JR.call(l_hud, :jm_setSlot, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))), __MODULE__.jm_s(this, 3), JR.int32(JR.d2i(__MODULE__.jm_n(this, 5))), JR.int32(JR.d2i(__MODULE__.jm_n(this, 6))), JR.int32(JR.d2i(__MODULE__.jm_n(this, 7))), (("yes" == __MODULE__.jm_p(this, 8)) || (__MODULE__.jm_p(this, 8) == "true"))])
                    nil
                jswitch == "SelectSlot" ->
                    JR.call(l_hud, :jm_select, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))), JR.call(JR.get(this, :state), :jm_frameIndex, [])])
                    nil
                jswitch == "SetAmmo" ->
                    JR.call(l_hud, :jm_ammo, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))), JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))), JR.int32(JR.d2i(__MODULE__.jm_n(this, 3)))])
                    nil
                jswitch == "SetReloadTimeLeft" ->
                    JR.call(l_hud, :jm_reload, [__MODULE__.jm_n(this, 1), __MODULE__.jm_n(this, 2)])
                    nil
                jswitch == "TriggerFireFlash" or jswitch == "TriggerEmptyFlash" ->
                    JR.call(l_hud, :jm_flash, [:os.system_time(:millisecond), (l_operation == "TriggerEmptyFlash")])
                    nil
                true ->
                    throw({:jreturn, false})
            end
            JR.lset(f, :matched, true)
        end)
        throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :matched))})
    end)
  end


  def jm_upgradePicker(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
        l_operation = JR.substring(JR.get(this, :type), JR.add(JR.call(JR.get(this, :type), :jm_lastIndexOf, ["::"]), 2))
        l_frame = JR.call(JR.get(this, :state), :jm_frameIndex, [])
        JR.lset(f, :matches, false)
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            l_picker = JR.get(JR.lget(f, :layer), :upgradePicker)
            if (l_picker == GDUpgradePicker.jstatic_EMPTY()) do
                throw(:jcontinue)
            end
            JR.call(l_picker, :jm_input, [JR.get(this, :state), JR.lget(f, :layer)])
            jswitch = l_operation
            cond do
                jswitch == "IsOpen" ->
                    JR.lset(f, :matches, JR.bit_or(JR.lget(f, :matches), JR.call(l_picker, :jm_isOpen, [])))
                    throw(:jcontinue)
                jswitch == "WasCardPicked" ->
                    JR.lset(f, :matches, JR.bit_or(JR.lget(f, :matches), JR.call(l_picker, :jm_wasPicked, [l_frame])))
                    throw(:jcontinue)
                jswitch == "IsCardPicked" ->
                    JR.lset(f, :matches, JR.bit_or(JR.lget(f, :matches), JR.call(l_picker, :jm_picked, [l_frame, __MODULE__.jm_s(this, 1)])))
                    throw(:jcontinue)
                jswitch == "WasRerolled" ->
                    JR.lset(f, :matches, JR.bit_or(JR.lget(f, :matches), JR.call(l_picker, :jm_rerolled, [l_frame])))
                    throw(:jcontinue)
                jswitch == "Clear" ->
                    JR.call(l_picker, :jm_clear, [])
                    nil
                jswitch == "AddCard" ->
                    JR.call(l_picker, :jm_add, [__MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2), __MODULE__.jm_s(this, 3), __MODULE__.jm_s(this, 4), __MODULE__.jm_s(this, 5), __MODULE__.jm_s(this, 6), __MODULE__.jm_s(this, 7)])
                    nil
                jswitch == "SetTitle" ->
                    JR.rput(l_picker, :title, __MODULE__.jm_s(this, 1))
                    nil
                jswitch == "SetSubtitle" ->
                    JR.rput(l_picker, :subtitle, __MODULE__.jm_s(this, 1))
                    nil
                jswitch == "SetRerollText" ->
                    JR.rput(l_picker, :rerollText, __MODULE__.jm_s(this, 1))
                    nil
                jswitch == "SetRerollCount" ->
                    JR.put(l_picker, :rerolls, max(0, JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))))
                    nil
                jswitch == "Open" ->
                    JR.call(l_picker, :jm_open, [JR.get(this, :state)])
                    nil
                jswitch == "Close" ->
                    JR.call(l_picker, :jm_close, [JR.get(this, :state)])
                    nil
                true ->
                    throw({:jreturn, false})
            end
            JR.lset(f, :matches, true)
        end)
        throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :matches))})
    end)
  end


  def jm_inventory(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
        l_op = JR.substring(JR.get(this, :type), JR.add(JR.call(JR.get(this, :type), :jm_lastIndexOf, ["::"]), 2))
        JR.lset(f, :matched, false)
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            l_shop = JR.get(JR.lget(f, :layer), :shop)
            if (l_shop == GDShopDialog.jstatic_EMPTY()) do
                throw(:jcontinue)
            end
            JR.call(l_shop, :jm_input, [JR.get(this, :state), JR.lget(f, :layer)])
            jswitch = l_op
            cond do
                jswitch == "IsOpen" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), JR.call(JR.lget(f, :layer), :jm_isVisible, [])))
                    throw(:jcontinue)
                jswitch == "IsItemBought" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), !JR.call(JR.call(l_shop, :jm_bought, []), :jm_isEmpty, [])))
                    throw(:jcontinue)
                jswitch == "WasItemBought" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), JR.call(JR.call(l_shop, :jm_bought, []), :jm_equals, [__MODULE__.jm_s(this, 1)])))
                    throw(:jcontinue)
                jswitch == "IsPurchaseFailed" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), !JR.call(JR.call(l_shop, :jm_failure, []), :jm_isEmpty, [])))
                    throw(:jcontinue)
                jswitch == "WasClosed" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), JR.call(l_shop, :jm_closed, [JR.call(JR.get(this, :state), :jm_frameIndex, [])])))
                    throw(:jcontinue)
                jswitch == "IsItemLocked" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), (JR.call(l_shop, :jm_known, [__MODULE__.jm_s(this, 1)]) && JR.get(JR.call(l_shop, :jm_item, [__MODULE__.jm_s(this, 1)]), :locked))))
                    throw(:jcontinue)
                jswitch == "Open" ->
                    JR.call(l_shop, :jm_open, [JR.lget(f, :layer), JR.call(JR.get(this, :state), :jm_frameIndex, [])])
                    nil
                jswitch == "Amount" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), __MODULE__.jm_matches(this, JR.call(l_shop, :jm_amount, []), 1)))
                    throw(:jcontinue)
                jswitch == "SetAmount" ->
                    JR.call(l_shop, :jm_amount, [JR.int32(JR.d2i(__MODULE__.jm_adjusted(this, JR.call(l_shop, :jm_amount, []), 1)))])
                    nil
                jswitch == "SetAmountInstantly" ->
                    JR.call(l_shop, :jm_amount, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))])
                    nil
                jswitch == "SetMoney" ->
                    JR.call(l_shop, :jm_money, [__MODULE__.jm_s(this, 1), JR.int32(JR.d2i(__MODULE__.jm_n(this, 2)))])
                    nil
                jswitch == "AddItem" ->
                    JR.call(l_shop, :jm_add, [__MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2), __MODULE__.jm_s(this, 3), JR.int32(JR.d2i(__MODULE__.jm_n(this, 4))), __MODULE__.jm_s(this, 5), __MODULE__.jm_s(this, 6)])
                    nil
                jswitch == "AddItemsFromVariable" ->
                    JR.lset(f, :source, __MODULE__.jm_p(this, 1))
                    JR.lset(f, :values, JR.call(JR.get(this, :variables), :jm_get, [JR.call(this, :jm_owner, [JR.lget(f, :source)]), JR.lget(f, :source)]))
                    (jloop_n127229 = fn jloop_n127229, l_i ->
                      if JR.call(JR.get(this, :variables), :jm_has, [JR.lget(f, :values), JR.str(l_i)]) do
                        JR.lset(f, :row, JR.call(JR.get(this, :variables), :jm_get, [JR.lget(f, :values), JR.str(l_i)]))
                        JR.call(l_shop, :jm_add, [JR.call(JR.call(JR.get(this, :variables), :jm_get, [JR.lget(f, :row), "Id"]), :jm_toString, []), JR.call(JR.call(JR.get(this, :variables), :jm_get, [JR.lget(f, :row), "Title"]), :jm_toString, []), JR.call(JR.call(JR.get(this, :variables), :jm_get, [JR.lget(f, :row), "Description"]), :jm_toString, []), JR.int32(JR.d2i(JR.call(this, :jm_numericVariable, [JR.lget(f, :row), "Price"]))), JR.call(JR.call(JR.get(this, :variables), :jm_get, [JR.lget(f, :row), "Icon"]), :jm_toString, []), JR.call(JR.call(JR.get(this, :variables), :jm_get, [JR.lget(f, :row), "Category"]), :jm_toString, [])])
                        jloop_n127229.(jloop_n127229, JR.int32(l_i + 1))
                      end
                    end
                    jloop_n127229.(jloop_n127229, 0))
                    nil
                jswitch == "SaveToVariable" or jswitch == "LoadFromVariable" ->
                    JR.lset(f, :path, JR.str(__MODULE__.jm_p(this, 1)) <> ".ShopInventory")
                    if ("SaveToVariable" == l_op) do
                        JR.call(JR.get(this, :variables), :jm_set, [JR.call(this, :jm_owner, [JR.lget(f, :path)]), JR.lget(f, :path), JR.call(l_shop, :jm_save, [])])
                    else
                        if JR.call(JR.get(this, :variables), :jm_has, [JR.call(this, :jm_owner, [JR.lget(f, :path)]), JR.lget(f, :path)]) do
                        JR.call(l_shop, :jm_load, [JR.call(JR.call(JR.get(this, :variables), :jm_get, [JR.call(this, :jm_owner, [JR.lget(f, :path)]), JR.lget(f, :path)]), :jm_toString, [])])
                    end
                    end
                    nil
                true ->
                    JR.lset(f, :id, __MODULE__.jm_s(this, 1))
                    if !JR.call(l_shop, :jm_known, [JR.lget(f, :id)]) do
                        throw(:jcontinue)
                    end
                    JR.lset(f, :item, JR.call(l_shop, :jm_item, [JR.lget(f, :id)]))
                    jswitch = l_op
                    cond do
                        jswitch == "SetItemMaxLevel" ->
                            JR.put(JR.lget(f, :item), :max, max(0, JR.int32(JR.d2i(__MODULE__.jm_n(this, 2)))))
                            nil
                        jswitch == "SetItemLevel" ->
                            JR.put(JR.lget(f, :item), :level, max(0, JR.int32(JR.d2i(__MODULE__.jm_n(this, 2)))))
                            nil
                        jswitch == "SetItemPriceMultiplier" ->
                            JR.put(JR.lget(f, :item), :multiplier, max(0, __MODULE__.jm_n(this, 2)))
                            nil
                        jswitch == "SetItemCurrency" ->
                            JR.rput(JR.lget(f, :item), :currency, __MODULE__.jm_s(this, 2))
                            nil
                        jswitch == "SetItemCanBeEquipped" ->
                            JR.put(JR.lget(f, :item), :equip, (("yes" == __MODULE__.jm_p(this, 2)) || (__MODULE__.jm_p(this, 2) == "true")))
                            nil
                        jswitch == "EquipItem" ->
                            JR.call(l_shop, :jm_equip, [JR.lget(f, :item)])
                            nil
                        jswitch == "LockItem" ->
                            JR.put(JR.lget(f, :item), :locked, (("yes" == __MODULE__.jm_p(this, 2)) || (__MODULE__.jm_p(this, 2) == "true")))
                            JR.rput(JR.lget(f, :item), :lockReason, __MODULE__.jm_s(this, 3))
                            nil
                        true ->
                            throw({:jreturn, false})
                    end
                    nil
            end
            JR.lset(f, :matched, true)
        end)
        throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :matched))})
    end)
  end


  def jm_dialog(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if (JR.get(this, :type) == "SettingsDialog::IsToggleOn") do
            throw({:jreturn, (JR.get(this, :inverted) != ((JR.call(JR.get(JR.get(this, :state), :dialogs), :jm_number, [__MODULE__.jm_s(this, 1)]) >= 0.5)))})
        end
        if (JR.get(this, :type) == "SettingsDialog::ChoiceValue") do
            throw({:jreturn, (JR.get(this, :inverted) != GDInstructionOperands.jm_compare(JR.call(JR.call(JR.get(JR.get(this, :state), :dialogs), :jm_label, [__MODULE__.jm_s(this, 3)]), :jm_compareTo, [__MODULE__.jm_s(this, 2)]), __MODULE__.jm_p(this, 1), 0))})
        end
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
        l_operation = JR.substring(JR.get(this, :type), JR.add(JR.call(JR.get(this, :type), :jm_lastIndexOf, ["::"]), 2))
        JR.lset(f, :matched, false)
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            l_dialog = JR.get(JR.lget(f, :layer), :dialog)
            if (l_dialog == GDSettingsDialog.jstatic_EMPTY()) do
                throw(:jcontinue)
            end
            JR.call(l_dialog, :jm_input, [JR.get(this, :state), JR.lget(f, :layer)])
            jswitch = l_operation
            cond do
                jswitch == "AddSlider" ->
                    JR.call(l_dialog, :jm_slider, [JR.get(this, :state), __MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5), __MODULE__.jm_n(this, 6), __MODULE__.jm_s(this, 7), __MODULE__.jm_s(this, 8)])
                    nil
                jswitch == "AddChoice" ->
                    JR.call(l_dialog, :jm_choice, [JR.get(this, :state), __MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2), __MODULE__.jm_s(this, 3), JR.int32(JR.d2i(__MODULE__.jm_n(this, 4))), __MODULE__.jm_s(this, 5)])
                    nil
                jswitch == "AddToggle" ->
                    JR.call(l_dialog, :jm_toggle, [JR.get(this, :state), __MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2), (JR.call("yes", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 3)]) || (__MODULE__.jm_p(this, 3) == "true")), __MODULE__.jm_s(this, 4)])
                    nil
                jswitch == "SetDescription" ->
                    JR.call(l_dialog, :jm_describe, [__MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2)])
                    nil
                jswitch == "Open" ->
                    JR.call(l_dialog, :jm_open, [JR.get(this, :state), JR.lget(f, :layer)])
                    nil
                jswitch == "IsOpen" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), JR.call(JR.lget(f, :layer), :jm_isVisible, [])))
                    throw(:jcontinue)
                jswitch == "WasClosed" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), JR.call(l_dialog, :jm_wasClosed, [JR.call(JR.get(this, :state), :jm_frameIndex, [])])))
                    throw(:jcontinue)
                jswitch == "WasAnySettingChanged" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), JR.call(l_dialog, :jm_changed, [JR.call(JR.get(this, :state), :jm_frameIndex, [])])))
                    throw(:jcontinue)
                jswitch == "IsSelectionMoved" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), JR.call(l_dialog, :jm_moved, [JR.call(JR.get(this, :state), :jm_frameIndex, [])])))
                    throw(:jcontinue)
                jswitch == "IsButtonClicked" ->
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), JR.call(l_dialog, :jm_clicked, [__MODULE__.jm_s(this, 1)])))
                    throw(:jcontinue)
                true ->
                    throw({:jreturn, false})
            end
            JR.lset(f, :matched, true)
        end)
        throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :matched))})
    end)
  end


  def jm_withAbsorptionSlots(this, p_source, p_target) when is_integer(p_source) and is_integer(p_target) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :absorptionSource, p_source)
        JR.put(this, :absorptionTarget, p_target)
        throw({:jreturn, this})
    end)
  end

  def jm_withAbsorptionSlots(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withAbsorptionSlots, [this, a1, a2])


  def jm_execute(this, p_index, p_picked) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.rput(this, :context, p_picked)
        JR.call(JR.get(this, :selection), :jm_clear, [])
        JR.rput(this, :selected, 0)
        if (!(JR.get(this, :directoryResult) == "") && !JR.call(GDDirectories.jstatic_OK(), :jm_equals, [JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), JR.get(this, :directoryResult)])])) do
            throw({:jreturn, false})
        end
        if ((((JR.get(this, :type) == "Absorbus::PlaceImage") || (JR.get(this, :type) == "Absorbus::RemoveWithImage")) || (JR.get(this, :type) == "Absorbus::Absorb")) || (JR.get(this, :type) == "Absorbus::AreGoingNearer")) do
            throw({:jreturn, (JR.get(this, :inverted) != GDAbsorbus.jm_execute(this, JR.get(this, :type), p_picked, JR.get(this, :absorptionSource), JR.get(this, :absorptionTarget)))})
        end
        if String.starts_with?(JR.get(this, :type), "JointConnector::") do
            throw({:jreturn, GDJointConnector.jm_execute(this, JR.get(this, :type), p_picked, p_index)})
        end
        if ((JR.get(this, :type) == "DungeonGenerator::GenerateDungeonRooms") || (JR.get(this, :type) == "DungeonGenerator::GenerateDungeonCave")) do
            throw({:jreturn, GDDungeonGenerator.jm_generate(this, String.ends_with?(JR.get(this, :type), "Cave"), JR.get(this, :namedObjects), JR.get(this, :dungeonImages))})
        end
        if (JR.get(this, :type) == "DungeonGenerator::IsRoomEntrance") do
            JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
            throw({:jreturn, (JR.get(this, :inverted) != ((!JR.call(JR.get(this, :selection), :jm_isEmpty, []) && (JR.call(this, :jm_numericVariable, [JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :selection)]), :gdObject), "__DungeonGenerator.IsRoomEntrance"]) != 0.0))))})
        end
        if String.starts_with?(JR.get(this, :type), "DialogueTree::") do
            throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(JR.get(this, :state), :dialogue), :jm_execute, [this, JR.substring(JR.get(this, :type), JR.string_length("DialogueTree::")), JR.call(JR.get(this, :state), :jm_frameIndex, [])]))})
        end
        if String.starts_with?(JR.get(this, :type), "BoidsMovement::BoidsMovement::") do
            JR.lset(f, :operation, JR.substring(JR.get(this, :type), JR.add(JR.call(JR.get(this, :type), :jm_lastIndexOf, ["::"]), 2)))
            if ("MoveToObject" == JR.lget(f, :operation)) do
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.get(this, :selection)])
                if JR.call(JR.get(this, :selection), :jm_isEmpty, []) do
                    throw({:jreturn, false})
                end
                JR.lset(f, :target, JR.call(JR.get(this, :selection), :jm_get, [0]))
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
                JR.lset(f, :weight, __MODULE__.jm_n(this, 3))
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :bird, jitem) end, fn ->
                    JR.call(JR.get(JR.get(this, :state), :flock), :jm_seek, [JR.lget(f, :bird), JR.lget(f, :target), JR.lget(f, :weight)])
                end)
            else
                if ("MoveToPosition" == JR.lget(f, :operation)) do
                JR.lset(f, :x, __MODULE__.jm_n(this, 2))
                JR.lset(f, :y, __MODULE__.jm_n(this, 3))
                JR.lset(f, :weight, __MODULE__.jm_n(this, 4))
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :bird, jitem) end, fn ->
                    JR.call(JR.get(JR.get(this, :state), :flock), :jm_seek, [JR.lget(f, :bird), JR.lget(f, :x), JR.lget(f, :y), JR.lget(f, :weight)])
                end)
            else
                if ("AvoidObject" == JR.lget(f, :operation)) do
                l_radius = __MODULE__.jm_n(this, 3)
                JR.lset(f, :weight, __MODULE__.jm_n(this, 4))
                l_obstacles = J.ArrayList.jnew()
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), l_obstacles])
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :bird, jitem) end, fn ->
                    JR.jforeach(l_obstacles, fn jitem -> JR.lset(f, :obstacle, jitem) end, fn ->
                        if (JR.lget(f, :bird) != JR.lget(f, :obstacle)) do
                            JR.call(JR.get(JR.get(this, :state), :flock), :jm_avoid, [JR.lget(f, :bird), JR.call(JR.get(JR.lget(f, :obstacle), :gdObject), :jm_CenterX, []), JR.call(JR.get(JR.lget(f, :obstacle), :gdObject), :jm_CenterY, []), l_radius, JR.lget(f, :weight)])
                        end
                    end)
                end)
            else
                if String.starts_with?(JR.lget(f, :operation), "Set") do
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
                JR.lset(f, :key, JR.substring(JR.lget(f, :operation), 3))
                JR.lset(f, :value, __MODULE__.jm_n(this, 2))
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :bird, jitem) end, fn ->
                    JR.call(JR.get(JR.get(this, :state), :flock), :jm_set, [JR.lget(f, :bird), JR.lget(f, :key), JR.lget(f, :value)])
                end)
            end
            end
            end
            end
            throw({:jreturn, true})
        end
        if ((JR.get(this, :type) == "GameOverDialog::GameOverDialog::SetScore") || (JR.get(this, :type) == "GameOverDialog::GameOverDialog::IsRetryClicked")) do
            JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
            JR.lset(f, :accepted, false)
            JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :dialogLayer, jitem) end, fn ->
                l_gameOver = JR.get(JR.lget(f, :dialogLayer), :gameOverDialog)
                if (l_gameOver == GDGameOverDialog.jstatic_EMPTY()) do
                    throw(:jcontinue)
                end
                if String.ends_with?(JR.get(this, :type), "::SetScore") do
                    JR.call(l_gameOver, :jm_setScore, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))])
                    JR.lset(f, :accepted, true)
                else
                    JR.lset(f, :accepted, JR.bit_or(JR.lget(f, :accepted), JR.call(l_gameOver, :jm_retryClicked, [JR.get(this, :state), JR.lget(f, :dialogLayer)])))
                end
            end)
            throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :accepted))})
        end
        if (JR.get(JR.get(JR.get(this, :state), :quests), :enabled) && (((((((String.starts_with?(JR.get(this, :type), "InventoryUI::") || String.starts_with?(JR.get(this, :type), "Objectives::")) || String.starts_with?(JR.get(this, :type), "ObjectiveMarker::")) || String.starts_with?(JR.get(this, :type), "PauseMenu::PauseDialog::")) || (JR.get(this, :type) == "Inventories::SetItemCount")) || (JR.get(this, :type) == "Inventories::SetIsItemEquipped")) || (JR.get(this, :type) == "Inventories::RemoveItem")))) do
            throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(JR.get(this, :state), :quests), :jm_process, [this, JR.get(this, :type)]))})
        end
        if String.starts_with?(JR.get(this, :type), "CharacterSelector::CharacterSelector::") do
            JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
            JR.lset(f, :operation, JR.substring(JR.get(this, :type), JR.add(JR.call(JR.get(this, :type), :jm_lastIndexOf, ["::"]), 2)))
            JR.lset(f, :matched, false)
            JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
                if (JR.get(JR.lget(f, :layer), :characterSelector) != GDCharacterSelector.jstatic_EMPTY()) do
                    JR.lset(f, :matched, JR.bit_or(JR.lget(f, :matched), JR.call(JR.get(JR.lget(f, :layer), :characterSelector), :jm_process, [this, JR.lget(f, :layer), JR.lget(f, :operation)])))
                end
            end)
            throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :matched))})
        end
        if String.starts_with?(JR.get(this, :type), "WeaponHUD::WeaponHUD::") do
            throw({:jreturn, __MODULE__.jm_weaponHud(this)})
        end
        if String.starts_with?(JR.get(this, :type), "UpgradePicker::UpgradePicker::") do
            throw({:jreturn, __MODULE__.jm_upgradePicker(this)})
        end
        if String.starts_with?(JR.get(this, :type), "DialogueBox::DialogueBox::") do
            throw({:jreturn, __MODULE__.jm_dialogueBox(this)})
        end
        if (JR.get(this, :type) == "FlashTransitionPainter::FlashTransitionPainter::PaintEffect") do
            throw({:jreturn, __MODULE__.jm_transition(this, true)})
        end
        if (JR.get(this, :type) == "FlashTransitionPainter::FlashTransitionPainter::PaintEffectIsEnd") do
            throw({:jreturn, __MODULE__.jm_transition(this, false)})
        end
        if (String.starts_with?(JR.get(this, :type), "Shop::ShopDialog::") || String.starts_with?(JR.get(this, :type), "Shop::CurrencyCounter::")) do
            throw({:jreturn, __MODULE__.jm_inventory(this)})
        end
        if (JR.get(this, :type) == "FloatingText::FloatingText::SetText") do
            JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 0), JR.get(this, :selection)])
            if JR.call(JR.get(this, :selection), :jm_isEmpty, []) do
                throw({:jreturn, false})
            end
            l_label = JR.call(JR.get(this, :selection), :jm_get, [JR.int32(JR.call(JR.get(this, :selection), :jm_size, []) - 1)])
            JR.rput(l_label, :floatingLabel, __MODULE__.jm_s(this, 2))
            JR.call(JR.get(JR.get(this, :state), :tweens), :jm_start, [l_label, "Notice", false, (JR.call(l_label, :jm_getYP, []) - JR.get(this, :noticeDistance)), "easeOutQuad", JR.call(JR.get(this, :state), :jm_sceneTime, []), JR.d2l(((1000.0 * JR.get(this, :noticeSeconds)))), true])
            throw({:jreturn, true})
        end
        if (String.starts_with?(JR.get(this, :type), "SettingsDialog::") || String.starts_with?(JR.get(this, :type), "PauseMenu::PauseDialog::")) do
            throw({:jreturn, __MODULE__.jm_dialog(this)})
        end
        if String.starts_with?(JR.get(this, :type), "TitleMenu::TitleMenu::") do
            JR.lset(f, :name, __MODULE__.jm_p(this, 0))
            JR.call(this, :jm_collect, [JR.lget(f, :name), JR.get(this, :selection)])
            l_check = String.ends_with?(JR.get(this, :type), "::WasAnyButtonClicked")
            JR.lset(f, :clicked, false)
            JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
                l_menu = JR.get(JR.lget(f, :layer), :titleMenu)
                if (l_menu == GDTitleMenu.jstatic_EMPTY()) do
                    throw(:jcontinue)
                end
                if (l_check && JR.call(l_menu, :jm_input, [JR.get(this, :state), JR.lget(f, :layer)])) do
                    JR.call(JR.get(JR.get(this, :state), :titleClicks), :jm_put, [JR.lget(f, :name), JR.call(l_menu, :jm_clicked, [])])
                    JR.lset(f, :clicked, true)
                else
                    if String.ends_with?(JR.get(this, :type), "::SetButtonEnabled") do
                    JR.call(l_menu, :jm_enable, [__MODULE__.jm_s(this, 1), (JR.call("yes", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 2)]) || JR.call("true", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 2)]))])
                else
                    if (String.ends_with?(JR.get(this, :type), "::ShowMenu") || String.ends_with?(JR.get(this, :type), "::HideMenu")) do
                    JR.call(l_menu, :jm_show, [JR.lget(f, :layer), String.ends_with?(JR.get(this, :type), "::ShowMenu")])
                end
                end
                end
            end)
            if (l_check && !JR.lget(f, :clicked)) do
                JR.call(JR.get(JR.get(this, :state), :titleClicks), :jm_remove, [JR.lget(f, :name)])
            end
            throw({:jreturn, (!l_check || (JR.get(this, :inverted) != JR.lget(f, :clicked)))})
        end
        if (JR.alength(JR.get(this, :choiceBounds)) > 0) do
            JR.call(this, :jm_collect, [JR.get(this, :choiceName), JR.get(this, :selection)])
            JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :choice, jitem) end, fn ->
                if JR.call(JR.get(this, :state), :jm_choiceClicked, [JR.lget(f, :choice), JR.get(this, :choiceBounds)]) do
                    throw({:jreturn, !JR.get(this, :inverted)})
                end
            end)
            throw({:jreturn, JR.get(this, :inverted)})
        end
        if (("RTSUnitSelection::IsSelected" == JR.get(this, :type)) || ("RTSUnitSelection::IsPreSelected" == JR.get(this, :type))) do
            JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
            l_pending = String.ends_with?(JR.get(this, :type), "::IsPreSelected")
            JR.jforeach(p_picked, fn jitem -> JR.lset(f, :unit, jitem) end, fn ->
                if ((JR.lget(f, :unit) != nil) && JR.call(JR.get(this, :selection), :jm_contains, [JR.lget(f, :unit)])) do
                    throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(JR.get(this, :state), :unitSelection), :jm_contains, [JR.lget(f, :unit), l_pending]))})
                end
            end)
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.call(JR.get(this, :selection), :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                JR.lset(f, :candidate, JR.call(JR.get(this, :selection), :jm_get, [JR.lget(f, :i)]))
                if ((p_index >= 0) && (JR.lget(f, :i) != p_index)) do
                    throw(:jcontinue)
                end
                if (JR.get(this, :inverted) != JR.call(JR.get(JR.get(this, :state), :unitSelection), :jm_contains, [JR.lget(f, :candidate), l_pending])) do
                    throw({:jreturn, true})
                end
            end)
            throw({:jreturn, false})
        end
        if (JR.get(this, :type) == "TileMapTools::TileIdAtObject") do
            throw({:jreturn, __MODULE__.jm_gridCell(this)})
        end
        if (JR.get(this, :sceneConditionArguments) >= 0) do
            throw({:jreturn, __MODULE__.jm_evaluateSceneCondition(this, p_index, p_picked)})
        end
        JR.lset(f, :name, __MODULE__.jm_p(this, 0))
        jswitch = JR.get(this, :type)
        jstart = cond do
            jswitch == "ObjectSlicer::SliceObjectIntoPieces" -> 0
            jswitch == "CreateByName" -> 1
            jswitch == "TileMapTools::SnapOnTile" or jswitch == "TileMapTools::SetTileIdAtObject" or jswitch == "TileMapTools::RemoveTileAtObject" -> 2
            jswitch == "RTSUnitSelection::RTSUnitSelection" -> 3
            jswitch == "RoomBasedCameraMovement::ActiveRoomChanged" -> 4
            jswitch == "RoomBasedCameraMovement::IsCameraMoving" -> 5
            jswitch == "RoomBasedCameraMovement::IsCameraZooming" -> 6
            jswitch == "RoomBasedCameraMovement::MoveCameraToActiveRoom" -> 7
            jswitch == "Noise::Create" -> 8
            jswitch == "Noise::SetSeed" -> 9
            jswitch == "Noise::SetFrequency" -> 10
            jswitch == "Noise::SetOctaves" -> 11
            jswitch == "Noise::SetPersistence" -> 12
            jswitch == "Noise::SetLacunarity" -> 13
            jswitch == "Checkpoints::SaveCheckpoint" or jswitch == "Checkpoints::CheckpointExist" or jswitch == "Checkpoints::LoadCheckpoint" -> 14
            jswitch == "CreateMultipleCopiesOfObject::CreateMultipleCopiesOfObject" -> 15
            jswitch == "RectangularFloodFill::RectangularFloodFill" -> 16
            jswitch == "ChatBubble::ChatBubble::DrawChatBubble" or jswitch == "ChatBubble::ChatBubble::DrawChatBubbleWithNameTag" -> 17
            jswitch == "SpriteMasking::Mask" -> 18
            jswitch == "SpriteMasking::MaskWithShapePainter" -> 19
            jswitch == "CurvedMovement::CreatePathFromSvg" -> 20
            jswitch == "CurvedMovement::ScalePath" -> 21
            jswitch == "SetSceneVariableAsBoolean" -> 22
            jswitch == "SceneVariableAsBoolean" -> 23
            jswitch == "ToggleSceneVariableAsBoolean" -> 24
            jswitch == "ToggleGlobalVariableAsBoolean" -> 25
            jswitch == "PushNumber" or jswitch == "SceneVariablePushNumber" -> 26
            jswitch == "GlobalVariablePushString" or jswitch == "PushString" -> 27
            jswitch == "ArrayTools::AppendAll" -> 28
            jswitch == "ArrayTools::ObjectShuffle" -> 29
            jswitch == "ArrayTools::Shuffle" or jswitch == "ArrayTools::Sort" -> 30
            jswitch == "VariableClearChildren" or jswitch == "ClearVariableChildren" -> 31
            jswitch == "SceneVariableRemoveAt" or jswitch == "GlobalVariableRemoveAt" -> 32
            jswitch == "SceneVariableChildCount" -> 33
            jswitch == "RemoveVariableAt" -> 34
            jswitch == "VariableRemoveChild" -> 35
            jswitch == "VariableChildExists2" -> 36
            jswitch == "VariableChildCount" -> 37
            jswitch == "CompareArgumentAsNumber" -> 38
            jswitch == "CopyVariableToArgument" or jswitch == "CopyVariableToArgument2" -> 39
            jswitch == "CopyArgumentToVariable2" -> 40
            jswitch == "SendAsyncRequest" -> 41
            jswitch == "UnloadFile" -> 42
            jswitch == "SpatialSound::SetSoundPosition" -> 43
            jswitch == "SpatialSound::SetListenerPosition" -> 44
            jswitch == "GlobalVariableAsBoolean" -> 45
            jswitch == "SetGlobalVariableAsBoolean" -> 46
            jswitch == "GlobalVolume" -> 47
            jswitch == "Toolbar::SelectedTool" -> 48
            jswitch == "Toolbar::SetTool" -> 49
            jswitch == "Toolbar::UpdateToolSelection" -> 50
            jswitch == "SetGlobalVolume" or jswitch == "ModGlobalVolume" -> 51
            jswitch == "SetSoundChannelPitch" or jswitch == "SetSoundChannelVolume" or jswitch == "SetMusicChannelVolume" or jswitch == "ModVolumeMusicCanal" or jswitch == "ModPitchMusicChannel" or jswitch == "ModPlayingOffsetMusicChannel" or jswitch == "ModPlayingOffsetSoundChannel" -> 52
            jswitch == "SoundChannelPlayingOffset" or jswitch == "MusicChannelPlayingOffset" -> 53
            jswitch == "SoundChannelPitch" -> 54
            jswitch == "StopSoundChannel" -> 55
            jswitch == "StopMusicChannel" -> 56
            jswitch == "UnloadAllAudio" -> 57
            jswitch == "MusicPlaying" -> 58
            jswitch == "MusicPaused" -> 59
            jswitch == "SoundChannelVolume" -> 60
            jswitch == "MusicChannelVolume" or jswitch == "MusicCanalVolume" -> 61
            jswitch == "FileSystem::MakeDirectory" or jswitch == "FileSystem.MakeDirectory" -> 62
            jswitch == "Screenshot::TakeScreenshot" -> 63
            jswitch == "ShowLayer" or jswitch == "HideLayer" -> 64
            jswitch == "LayerVisible" -> 65
            jswitch == "SetWindowTitle" -> 66
            jswitch == "SetAdaptGameResolutionAtRuntime" -> 67
            jswitch == "SetGameResolutionResizeMode" -> 68
            jswitch == "HideCursor" or jswitch == "CacheSouris" -> 69
            jswitch == "ShowCursor" or jswitch == "MontreSouris" -> 70
            jswitch == "IsMouseInsideCanvas" -> 71
            jswitch == "CameraBorderLeft" -> 72
            jswitch == "CameraBorderTop" -> 73
            jswitch == "CameraBorderRight" -> 74
            jswitch == "CameraBorderBottom" -> 75
            jswitch == "CameraAngle" -> 76
            jswitch == "SetCameraAngle" or jswitch == "RotateCamera" -> 77
            jswitch == "SetGameResolutionSize" -> 78
            jswitch == "FollowObjectsWithCamera::FollowObjectsWithCamera" or jswitch == "FollowObjectsWithCamera::FollowMultipleObjectsWithCamera" -> 79
            jswitch == "CopyCameraSettings::CopyCameraSettings" -> 80
            jswitch == "TravelToRandomPositions::TravelToRandomPositions" -> 81
            jswitch == "Tween::TweenSceneVariableNumber3" -> 82
            jswitch == "Tween::TweenCameraPosition" -> 83
            jswitch == "ZoomCamera" -> 84
            jswitch == "SetCameraCenterX" -> 85
            jswitch == "SetCameraCenterY" -> 86
            jswitch == "ClampCamera" -> 87
            jswitch == "DragCameraWithPointer::DragCameraWithPointer" -> 88
            jswitch == "PauseMusicChannel" or jswitch == "ResumeMusicChannel" or jswitch == "RePlaySoundCanal" or jswitch == "PauseSoundCanal" or jswitch == "FadeMusicVolume" or jswitch == "FadeSoundVolume" -> 89
            jswitch == "MouseX" or jswitch == "CursorX" -> 90
            jswitch == "MouseY" or jswitch == "SourisY" -> 91
            jswitch == "SoundPaused" -> 92
            jswitch == "SoundStopped" -> 93
            jswitch == "SoundPlaying" -> 94
            jswitch == "VarScene" -> 95
            jswitch == "NumberVariable" -> 96
            jswitch == "StringVariable" -> 97
            jswitch == "SetStringVariable" -> 98
            jswitch == "JSONToVariableStructure2" or jswitch == "JSONToGlobalVariableStructure" -> 99
            jswitch == "ModVarGlobalTxt" -> 100
            jswitch == "ModVarGlobal" -> 101
            jswitch == "ModVarSceneTxt" -> 102
            jswitch == "ModVarScene" -> 103
            jswitch == "SetNumberVariable" -> 104
            jswitch == "PinchGesture::IsPinching" -> 105
            jswitch == "TouchX" or jswitch == "TouchY" -> 106
            jswitch == "HasTouchEnded" -> 107
            jswitch == "SystemInfo::HasTouchScreen" -> 108
            jswitch == "SystemInfo::IsPreview" -> 109
            jswitch == "AnyKeyReleased" -> 110
            jswitch == "VoiceRecognition::StartListening" -> 111
            jswitch == "VoiceRecognition::OnSuccess" -> 112
            jswitch == "VoiceRecognition::OnError" -> 113
            jswitch == "Gamepads::C_Any_Button_pressed" -> 114
            jswitch == "Gamepads::C_Button_released" -> 115
            jswitch == "SpriteMultitouchJoystick::StickForce" or jswitch == "SpriteMultitouchJoystick::StickAngle" -> 116
            jswitch == "Gamepads::StickForce" -> 117
            jswitch == "Gamepads::IsButtonJustPressed" -> 118
            jswitch == "Gamepads::C_any_button_released" -> 119
            jswitch == "SpriteMultitouchJoystick::HasTouchStartedOnScreenSide" -> 120
            jswitch == "Player::IsSteppingOnFloor" -> 121
            jswitch == "MousePointerLock::RequestPointerLock" -> 122
            jswitch == "MousePointerLock::ExitPointerLock" -> 123
            jswitch == "MousePointerLock::isPointerActuallyLocked" -> 124
            jswitch == "MousePointerLock::isPointerLockUnavailable" -> 125
            jswitch == "MousePointerLock::isPointerLocked" or jswitch == "MousePointerLock::isEmulatingPointerLock" -> 126
            jswitch == "MousePointerLock::IsMoving" -> 127
            jswitch == "MousePointerLock::MovementX" or jswitch == "MousePointerLock::MovementY" -> 128
            jswitch == "MousePointerLock::TouchSpeedFactor" -> 129
            jswitch == "MousePointerLock::SetMovementX" -> 130
            jswitch == "MousePointerLock::SetMovementY" -> 131
            jswitch == "MousePointerLock::SetTouchSpeedFactor" -> 132
            jswitch == "CursorMovement::CursorIsMoving" -> 133
            jswitch == "CursorMovement::CursorStayStill" -> 134
            jswitch == "Gamepads::C_Controller_X_is_connected" -> 135
            jswitch == "Gamepads::C_Controller_type" -> 136
            jswitch == "Gamepads::C_Axis_pushed" or jswitch == "SpriteMultitouchJoystick::IsDirectionPushed4Way" -> 137
            jswitch == "Gamepads::C_Button_pressed" -> 138
            jswitch == "SpriteMultitouchJoystick::IsButtonPressed" -> 139
            jswitch == "BackButton::onBackButtonPressed" -> 140
            jswitch == "KeyFromTextPressed" or jswitch == "KeyPressed" -> 141
            jswitch == "DeviceVibration::StartVibration" -> 142
            jswitch == "DeviceVibration::StartVibrationPattern" -> 143
            jswitch == "SaveState::SetVariableSaveConfiguration" -> 144
            jswitch == "SaveState::SaveJustSucceeded" or jswitch == "SaveState::SaveJustFailed" or jswitch == "SaveState::LoadJustSucceeded" or jswitch == "SaveState::LoadJustFailed" -> 145
            jswitch == "SaveState::TimeSinceLastSave" or jswitch == "SaveState::TimeSinceLastLoad" -> 146
            jswitch == "DeviceSensors::ActivateOrientationListener" -> 147
            jswitch == "DeviceSensors::DeactivateOrientationListener" -> 148
            jswitch == "DeviceSensors::OrientationSensorActive" -> 149
            jswitch == "DeviceVibration::StopVibration" -> 150
            jswitch == "ResetTimer" -> 151
            jswitch == "NoCollisionPoint" or jswitch == "AnyCollisionPoint" -> 152
            jswitch == "NoCursorOnVisibleObject" or jswitch == "NoCursorOnObject" or jswitch == "CursorOnAny" -> 153
            jswitch == "NoJoystickPressed" or jswitch == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsPressed" -> 154
            jswitch == "MouseButtonFromTextPressed" or jswitch == "SourisBouton" or jswitch == "MouseButtonPressed" -> 155
            jswitch == "SwipeGesture::EnableSwipeDetection" -> 156
            jswitch == "SwipeGesture::SetLayer" -> 157
            jswitch == "SwipeGesture::DrawSwipe" -> 158
            jswitch == "SwipeGesture::IsSwipeInProgress" -> 159
            jswitch == "SwipeGesture::HasSwipeJustEnded" -> 160
            jswitch == "SwipeGesture::SwipeDirection_4way" -> 161
            jswitch == "SwipeGesture::Distance" or jswitch == "SwipeGesture::Duration" -> 162
            jswitch == "AnyKeyPressed" -> 163
            jswitch == "NbObjet" -> 164
            jswitch == "KeyReleased" -> 165
            jswitch == "MouseButtonReleased" -> 166
            jswitch == "Physics2::GravityY" -> 167
            jswitch == "Physics2::PrismaticJointLimitsEnabled" or jswitch == "Physics2::PrismaticJointMotorEnabled" or jswitch == "Physics2::RevoluteJointLimitsEnabled" or jswitch == "Physics2::RevoluteJointMotorEnabled" or jswitch == "Physics2::WheelJointMotorEnabled" -> 168
            jswitch == "Physics2::DistanceJointDampingRatio" or jswitch == "Physics2::DistanceJointFrequency" or jswitch == "Physics2::DistanceJointLength" or jswitch == "Physics2::EnablePrismaticJointLimits" or jswitch == "Physics2::EnablePrismaticJointMotor" or jswitch == "Physics2::EnableRevoluteJointMotor" or jswitch == "Physics2::EnableWheelJointMotor" or jswitch == "Physics2::FrictionJointMaxForce" or jswitch == "Physics2::FrictionJointMaxTorque" or jswitch == "Physics2::GearJointRatio" or jswitch == "Physics2::MotorJointAngularOffset" or jswitch == "Physics2::MotorJointCorrectionFactor" or jswitch == "Physics2::MotorJointMaxForce" or jswitch == "Physics2::MotorJointMaxTorque" or jswitch == "Physics2::MotorJointOffset" or jswitch == "Physics2::MouseJointDampingRatio" or jswitch == "Physics2::MouseJointFrequency" or jswitch == "Physics2::MouseJointMaxForce" or jswitch == "Physics2::PrismaticJointLimits" or jswitch == "Physics2::PrismaticJointMaxMotorForce" or jswitch == "Physics2::PrismaticJointMotorSpeed" or jswitch == "Physics2::RevoluteJointLimits" or jswitch == "Physics2::RevoluteJointMaxMotorTorque" or jswitch == "Physics2::RopeJointMaxLength" or jswitch == "Physics2::WeldJointDampingRatio" or jswitch == "Physics2::WeldJointFrequency" or jswitch == "Physics2::WheelJointDampingRatio" or jswitch == "Physics2::WheelJointFrequency" or jswitch == "Physics2::RevoluteJointMotorSpeed" or jswitch == "Physics2::EnableRevoluteJointLimits" or jswitch == "Physics2::WheelJointMaxMotorTorque" or jswitch == "Physics2::WheelJointMotorSpeed" -> 169
            jswitch == "Physics2::Gravity" -> 170
            jswitch == "Physics2::TimeScale" -> 171
            jswitch == "Physics2::JointReactionForce" -> 172
            jswitch == "Physics2::MouseJointTarget" -> 173
            jswitch == "Physics2::Remove joint" -> 174
            jswitch == "HasAnyTouchOrMouseStarted" or jswitch == "HasAnyTouchStarted" -> 175
            jswitch == "KeyFromTextJustPressed" -> 176
            jswitch == "SetBooleanVariable" -> 177
            jswitch == "BooleanVariable" -> 178
            jswitch == "VarGlobalTxt" -> 179
            jswitch == "BuiltinCommonInstructions::CompareStrings" -> 180
            jswitch == "TimerPaused" -> 181
            jswitch == "PauseTimer" -> 182
            jswitch == "UnPauseTimer" -> 183
            jswitch == "RepeatEveryXSeconds::Repeat" -> 184
            jswitch == "Timer" -> 185
            jswitch == "KeyFromTextReleased" -> 186
            jswitch == "CompareTimer" -> 187
            jswitch == "Inventories::HasItem" -> 188
            jswitch == "Inventories::AddItem" or jswitch == "Inventories::RemoveItem" -> 189
            jswitch == "Sticker::IsStuck" or jswitch == "Sticker::Sticker::IsStuck" -> 190
            jswitch == "Distance" -> 191
            jswitch == "LinkTools::LinkPathFinding::MoveTo" or jswitch == "LinkTools::LinkPathFinding::ForgetPath" or jswitch == "LinkTools::LinkPathFinding::HasReachedNode" or jswitch == "LinkTools::LinkPathFinding::HasReachedDestination" or jswitch == "LinkTools::LinkPathFinding::IsMoving" -> 192
            jswitch == "LinkTools::CanReach" -> 193
            jswitch == "LinkTools::CanReachWithMaxWeight" or jswitch == "LinkTools::CanReachWithMaxLength" -> 194
            jswitch == "Isometry::SnapObjectToIsometricVirtualGrid" -> 195
            jswitch == "LinkTools::LinkIsometricRectangularNeighbors" -> 196
            jswitch == "MinesweeperFunctions::CalculateGridNeighbors" -> 197
            jswitch == "LinkTools::LinkHexagonalNeighbors" -> 198
            jswitch == "LinkedObjects::PickObjectsLinkedTo" -> 199
            jswitch == "LinkedObjects::RemoveLinkBetween" -> 200
            jswitch == "LinkedObjects::RemoveAllLinksOf" -> 201
            jswitch == "RectangleMovement::MoveToNearestCorner" or jswitch == "RectangleMovement::MoveAlongBorderOfObject" -> 202
            jswitch == "LinkedObjects::LinkObjects" -> 203
            jswitch == "CharacterMovement::ChooseAnimationDirection" -> 204
            jswitch == "PickRandomInstance" or jswitch == "AjoutHasard" -> 205
            jswitch == "ObjectStack::Contains" or jswitch == "ObjectStack::ContainsAt" or jswitch == "ObjectStack::HasOnTop" or jswitch == "ObjectStack::ContainsBetween" -> 206
            jswitch == "SnapToGrid::SnapObjectToVirtualGrid" -> 207
            jswitch == "AjoutObjConcern" or jswitch == "PickAllInstances" -> 208
            jswitch == "Raycaster3D::RaycastFromCameraCenter" -> 209
            jswitch == "SceneInstancesCount" -> 210
            jswitch == "BuiltinCommonInstructions::CompareNumbers" or jswitch == "Egal" -> 211
            jswitch == "RenderToSprite::RenderObject" -> 212
            jswitch == "RenderToSprite::RenderScene" -> 213
            jswitch == "FixCamera" -> 214
            jswitch == "CentreCamera" or jswitch == "CenterCameraOnObject" -> 215
            jswitch == "SceneJustResumed" -> 216
            jswitch == "WithThreeJS::Rotate3DCameraLikeHead" -> 217
            jswitch == "ChangeTimeScale" -> 218
            jswitch == "ChangeLayerTimeScale" -> 219
            jswitch == "TimeScale" -> 220
            jswitch == "CameraCenterX" -> 221
            jswitch == "CameraCenterY" -> 222
            jswitch == "LayerTimeScale" -> 223
            true -> 224
        end
        JR.jswitch(fn ->
            if jstart <= 0 do
                throw({:jreturn, __MODULE__.jm_sliceObjects(this, p_picked)})
            end
            if jstart <= 1 do
                (
                    JR.lset(f, :requested, __MODULE__.jm_s(this, 2))
                    if !JR.call(JR.get(this, :namedObjects), :jm_containsKey, [JR.lget(f, :requested)]) do
                        throw({:jreturn, false})
                    end
                    JR.lset(f, :created, JR.call(JR.call(JR.get(this, :namedObjects), :jm_get, [JR.lget(f, :requested)]), :jm_create, [JR.get(this, :state), JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))), JR.int32(JR.d2i(__MODULE__.jm_n(this, 4))), __MODULE__.jm_s(this, 5)]))
                    __MODULE__.jm_pick(this, p_picked, JR.lget(f, :created))
                    throw({:jreturn, true})
                )
            end
            if jstart <= 2 do
                throw({:jreturn, __MODULE__.jm_gridCell(this)})
            end
            if jstart <= 3 do
                (
                    if (JR.alength(JR.get(this, :selectionBoxes)) == 0) do
                        throw({:jreturn, false})
                    end
                    JR.lset(f, :boxes, JR.aget(JR.get(this, :selectionBoxes), 0))
                    if (JR.call(JR.get(JR.lget(f, :boxes), :instances), :jm_size, []) == 0) do
                        JR.call(JR.lget(f, :boxes), :jm_create, [JR.get(this, :state), 0, 0, __MODULE__.jm_s(this, 3)])
                    end
                    JR.lset(f, :painter, JR.call(JR.get(JR.lget(f, :boxes), :instances), :jm_get, [0]))
                    JR.put(JR.get(JR.lget(f, :painter), :gdObject), :zOrder, JR.int32(JR.d2i(__MODULE__.jm_n(this, 4))))
                    JR.call(JR.lget(f, :painter), :jm_setPosition, [JR.call(JR.lget(f, :painter), :jm_getXP, []), JR.call(JR.lget(f, :painter), :jm_getYP, []), JR.get(JR.get(JR.lget(f, :painter), :gdObject), :zOrder)])
                    JR.call(JR.get(this, :state), :jm_updateDepth, [JR.lget(f, :painter)])
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                    JR.call(JR.get(JR.get(this, :state), :unitSelection), :jm_update, [JR.get(this, :state), JR.get(this, :selection), JR.lget(f, :painter), JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, []), __MODULE__.jm_p(this, 7), __MODULE__.jm_p(this, 5), __MODULE__.jm_p(this, 6), JR.get(this, :boxColor)])
                    throw({:jreturn, true})
                )
            end
            if jstart <= 4 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.get(JR.get(JR.get(this, :state), :roomCamera), :changed))})
            end
            if jstart <= 5 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.get(JR.get(JR.get(this, :state), :roomCamera), :moving))})
            end
            if jstart <= 6 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.get(JR.get(JR.get(this, :state), :roomCamera), :zooming))})
            end
            if jstart <= 7 do
                (
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                    JR.lset(f, :triggers, J.ArrayList.jnew())
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :triggers)])
                    if JR.call(JR.lget(f, :triggers), :jm_isEmpty, []) do
                        throw({:jreturn, false})
                    end
                    JR.call(JR.get(JR.get(this, :state), :roomCamera), :jm_follow, [JR.get(this, :state), JR.get(this, :selection), JR.get(JR.call(JR.lget(f, :triggers), :jm_get, [0]), :gdObject), __MODULE__.jm_s(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5), __MODULE__.jm_n(this, 6), __MODULE__.jm_n(this, 7), JR.call(JR.get(this, :util), :jm_SceneWindowWidth, []), JR.call(JR.get(this, :util), :jm_SceneWindowHeight, [])])
                    throw({:jreturn, true})
                )
            end
            if jstart <= 8 do
                JR.call(JR.get(JR.get(this, :state), :noiseFrequencies), :jm_putIfAbsent, [__MODULE__.jm_s(this, 1), 1.0])
                throw({:jreturn, true})
            end
            if jstart <= 9 do
                JR.call(JR.get(JR.get(this, :state), :noise), :jm_setSeed, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))])
                throw({:jreturn, true})
            end
            if jstart <= 10 do
                JR.call(JR.get(JR.get(this, :state), :noiseFrequencies), :jm_put, [__MODULE__.jm_s(this, 2), __MODULE__.jm_n(this, 1)])
                throw({:jreturn, true})
            end
            if jstart <= 11 do
                JR.call(JR.get(JR.get(this, :state), :noiseOctaves), :jm_put, [__MODULE__.jm_s(this, 2), max(1, JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))))])
                throw({:jreturn, true})
            end
            if jstart <= 12 do
                JR.call(JR.get(JR.get(this, :state), :noisePersistence), :jm_put, [__MODULE__.jm_s(this, 2), __MODULE__.jm_n(this, 1)])
                throw({:jreturn, true})
            end
            if jstart <= 13 do
                JR.call(JR.get(JR.get(this, :state), :noiseLacunarity), :jm_put, [__MODULE__.jm_s(this, 2), __MODULE__.jm_n(this, 1)])
                throw({:jreturn, true})
            end
            if jstart <= 14 do
                (
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                    JR.lset(f, :save, String.ends_with?(JR.get(this, :type), "::SaveCheckpoint"))
                    JR.lset(f, :exists, String.ends_with?(JR.get(this, :type), "::CheckpointExist"))
                    if JR.call(JR.get(this, :selection), :jm_isEmpty, []) do
                        throw({:jreturn, (JR.lget(f, :exists) && JR.get(this, :inverted))})
                    end
                    JR.lset(f, :key, __MODULE__.jm_s(this, (if JR.lget(f, :save), do: 4, else: (if JR.lget(f, :exists), do: 2, else: 3))))
                    JR.lset(f, :horizontal, "__Checkpoints.Position.X" <> JR.str(JR.lget(f, :key)))
                    JR.lset(f, :vertical, "__Checkpoints.Position.Y" <> JR.str(JR.lget(f, :key)))
                    if JR.lget(f, :save) do
                        JR.lset(f, :x, __MODULE__.jm_n(this, 2))
                        JR.lset(f, :y, __MODULE__.jm_n(this, 3))
                        JR.lset(f, :selectedOwner, false)
                        JR.jforeach(JR.get(this, :context), fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
                            if JR.call(JR.get(this, :selection), :jm_contains, [JR.lget(f, :candidate)]) do
                                JR.lset(f, :selectedOwner, true)
                                throw(:jbreak)
                            end
                        end)
                        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :owner, jitem) end, fn ->
                            if (JR.lget(f, :selectedOwner) && (JR.lget(f, :owner) != JR.call(this, :jm_sourceLayer, [JR.get(this, :selection)]))) do
                                throw(:jcontinue)
                            end
                            JR.call(JR.get(this, :variables), :jm_set, [JR.get(JR.lget(f, :owner), :gdObject), JR.lget(f, :horizontal), JR.lget(f, :x)])
                            JR.call(JR.get(this, :variables), :jm_set, [JR.get(JR.lget(f, :owner), :gdObject), JR.lget(f, :vertical), JR.lget(f, :y)])
                        end)
                        throw({:jreturn, true})
                    end
                    JR.lset(f, :owner, JR.get(JR.call(this, :jm_sourceLayer, [JR.get(this, :selection)]), :gdObject))
                    JR.lset(f, :present, (JR.call(JR.get(this, :variables), :jm_has, [JR.lget(f, :owner), JR.lget(f, :horizontal)]) && JR.call(JR.get(this, :variables), :jm_has, [JR.lget(f, :owner), JR.lget(f, :vertical)])))
                    if JR.lget(f, :exists) do
                        throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :present))})
                    end
                    if (!JR.lget(f, :present) && ((JR.call("yes", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 4)]) || JR.call("true", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 4)])))) do
                        throw({:jreturn, true})
                    end
                    JR.lset(f, :x, (if JR.lget(f, :present), do: JR.int32(JR.d2i(JR.call(this, :jm_numericVariable, [JR.lget(f, :owner), JR.lget(f, :horizontal)]))), else: 0))
                    JR.lset(f, :y, (if JR.lget(f, :present), do: JR.int32(JR.d2i(JR.call(this, :jm_numericVariable, [JR.lget(f, :owner), JR.lget(f, :vertical)]))), else: 0))
                    JR.lset(f, :targets, J.ArrayList.jnew())
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :targets)])
                    JR.jforeach(JR.lget(f, :targets), fn jitem -> JR.lset(f, :target, jitem) end, fn ->
                        JR.call(JR.lget(f, :target), :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(JR.lget(f, :target), :jm_getZP, [])])
                        JR.call(JR.lget(f, :target), :jm_updateGDObject, [0])
                    end)
                    throw({:jreturn, true})
                )
            end
            if jstart <= 15 do
                (
                    JR.lset(f, :copies, JR.call(JR.get(this, :namedObjects), :jm_get, [__MODULE__.jm_p(this, 1)]))
                    if (JR.lget(f, :copies) == nil) do
                        throw({:jreturn, false})
                    end
                    JR.call(JR.lget(f, :copies), :jm_createGrid, [JR.get(this, :state), JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))), JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5), __MODULE__.jm_n(this, 6), __MODULE__.jm_n(this, 7), __MODULE__.jm_s(this, 8), __MODULE__.jm_s(this, 9), JR.int32(JR.d2i(__MODULE__.jm_n(this, 10)))])
                    throw({:jreturn, true})
                )
            end
            if jstart <= 16 do
                (
                    if (JR.alength(JR.get(this, :floodTiles)) == 0) do
                        throw({:jreturn, false})
                    end
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                    JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :rectangle, jitem) end, fn ->
                        JR.call(JR.aget(JR.get(this, :floodTiles), 0), :jm_fill, [JR.get(this, :state), JR.get(JR.lget(f, :rectangle), :gdObject), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_s(this, 5), JR.int32(JR.d2i(__MODULE__.jm_n(this, 6)))])
                    end)
                    throw({:jreturn, true})
                )
            end
            if jstart <= 17 do
                JR.call(this, :jm_collect, [JR.lget(f, :name), JR.get(this, :selection)])
                if (JR.call(JR.get(this, :selection), :jm_isEmpty, []) || (JR.get(this, :bubble) == GDChatBubble.jstatic_NONE())) do
                    throw({:jreturn, false})
                end
                JR.call(JR.get(this, :bubble), :jm_update, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))), JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))), __MODULE__.jm_bubbleString(this, 0), __MODULE__.jm_bubbleString(this, 1)])
                throw({:jreturn, true})
            end
            if jstart <= 18 do
                JR.lset(f, :masks, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :masks)])
                if JR.call(JR.lget(f, :masks), :jm_isEmpty, []) do
                    throw({:jreturn, false})
                end
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :masked, jitem) end, fn ->
                    JR.call(JR.lget(f, :masked), :jm_clipToSprite, [JR.call(JR.lget(f, :masks), :jm_get, [0]), JR.get(this, :maskAnchorX), JR.get(this, :maskAnchorY)])
                end)
                throw({:jreturn, !JR.call(JR.get(this, :selection), :jm_isEmpty, [])})
            end
            if jstart <= 19 do
                JR.lset(f, :painters, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :painters)])
                if JR.call(JR.lget(f, :painters), :jm_isEmpty, []) do
                    throw({:jreturn, false})
                end
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :masked, jitem) end, fn ->
                    JR.rput(JR.lget(f, :masked), :fieldMask, JR.get(JR.call(JR.lget(f, :painters), :jm_get, [0]), :field))
                end)
                throw({:jreturn, !JR.call(JR.get(this, :selection), :jm_isEmpty, [])})
            end
            if jstart <= 20 do
                JR.call(JR.get(JR.get(this, :state), :curves), :jm_create, [__MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2)])
                throw({:jreturn, true})
            end
            if jstart <= 21 do
                JR.call(JR.get(JR.get(this, :state), :curves), :jm_scale, [__MODULE__.jm_s(this, 1), __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3)])
                throw({:jreturn, true})
            end
            if jstart <= 22 do
                JR.lset(f, :sceneFlag, (__MODULE__.jm_p(this, 1) == "true"))
                if (JR.call(JR.get(this, :variables), :jm_has, [JR.get(this, :scene), JR.lget(f, :name)]) && JR.instance_of(JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), JR.lget(f, :name)]), Number)) do
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), JR.lget(f, :name), (if JR.lget(f, :sceneFlag), do: 1, else: 0)])
                else
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), JR.lget(f, :name), JR.lget(f, :sceneFlag)])
                end
                throw({:jreturn, true})
            end
            if jstart <= 23 do
                JR.lset(f, :flagValue, JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), JR.lget(f, :name)]))
                JR.lset(f, :actualFlag, (if JR.instance_of(JR.lget(f, :flagValue), Number), do: (JR.call((JR.lget(f, :flagValue)), :jm_doubleValue, []) != 0), else: JR.call(true, :jm_equals, [JR.lget(f, :flagValue)])))
                throw({:jreturn, (JR.get(this, :inverted) != ((JR.lget(f, :actualFlag) == (__MODULE__.jm_p(this, 1) == "true"))))})
            end
            if jstart <= 24 do
                __MODULE__.jm_toggle(this, JR.get(this, :scene), JR.lget(f, :name))
                throw({:jreturn, true})
            end
            if jstart <= 25 do
                __MODULE__.jm_toggle(this, JR.get(this, :game), JR.lget(f, :name))
                throw({:jreturn, true})
            end
            if jstart <= 26 do
                JR.call(JR.get(this, :variables), :jm_resize, [(if (JR.get(this, :type) == "PushNumber"), do: JR.call(this, :jm_owner, [JR.lget(f, :name)]), else: JR.get(this, :scene)), JR.lget(f, :name), 0, __MODULE__.jm_n(this, 1), true])
                throw({:jreturn, true})
            end
            if jstart <= 27 do
                JR.call(JR.get(this, :variables), :jm_pushString, [(if (JR.get(this, :type) == "GlobalVariablePushString"), do: JR.get(this, :game), else: JR.call(this, :jm_owner, [JR.lget(f, :name)])), JR.lget(f, :name), __MODULE__.jm_s(this, 1)])
                throw({:jreturn, true})
            end
            if jstart <= 28 do
                JR.call(JR.get(this, :variables), :jm_appendAll, [JR.get(this, :scene), __MODULE__.jm_p(this, 1), __MODULE__.jm_p(this, 2)])
                throw({:jreturn, true})
            end
            if jstart <= 29 do
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :targetLayer, jitem) end, fn ->
                    JR.call(JR.get(this, :variables), :jm_reorder, [JR.get(JR.lget(f, :targetLayer), :gdObject), __MODULE__.jm_p(this, 2), true])
                end)
                throw({:jreturn, true})
            end
            if jstart <= 30 do
                JR.call(JR.get(this, :variables), :jm_reorder, [JR.get(this, :scene), __MODULE__.jm_p(this, 1), (JR.get(this, :type) == "ArrayTools::Shuffle")])
                throw({:jreturn, true})
            end
            if jstart <= 31 do
                JR.lset(f, :owner, JR.call(this, :jm_owner, [JR.lget(f, :name)]))
                JR.lset(f, :children, JR.call(JR.get(this, :variables), :jm_get, [JR.lget(f, :owner), JR.lget(f, :name)]))
                if JR.instance_of(JR.lget(f, :children), JArray) do
                    JR.call(JR.get(this, :variables), :jm_set, [JR.lget(f, :owner), JR.lget(f, :name), JR.anew_of(0, fn -> JR.anew(0, nil) end)])
                else
                    if ((JR.lget(f, :children) != nil) && JR.call(JR.class_name(JR.lget(f, :children)), :jm_isArray, [])) do
                    JR.call(JR.get(this, :variables), :jm_set, [JR.lget(f, :owner), JR.lget(f, :name), Array.jm_newInstance(JR.call(JR.class_name(JR.lget(f, :children)), :jm_getComponentType, []), 0)])
                else
                    if JR.instance_of(JR.lget(f, :children), J.HashMap) do
                    JR.call((JR.lget(f, :children)), :jm_clear, [])
                end
                end
                end
                throw({:jreturn, true})
            end
            if jstart <= 32 do
                JR.call(JR.get(this, :variables), :jm_removeAt, [(if (JR.get(this, :type) == "GlobalVariableRemoveAt"), do: JR.get(this, :game), else: JR.get(this, :scene)), JR.lget(f, :name), JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))])
                throw({:jreturn, true})
            end
            if jstart <= 33 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(JR.get(this, :variables), :jm_count, [JR.get(this, :scene), JR.lget(f, :name)]), 1))})
            end
            if jstart <= 34 do
                JR.call(JR.get(this, :variables), :jm_resize, [JR.call(this, :jm_owner, [JR.lget(f, :name)]), JR.lget(f, :name), JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))), 0, false])
                throw({:jreturn, true})
            end
            if jstart <= 35 do
                JR.call(JR.get(this, :variables), :jm_removeChild, [JR.call(this, :jm_owner, [JR.lget(f, :name)]), JR.lget(f, :name), __MODULE__.jm_s(this, 1)])
                throw({:jreturn, true})
            end
            if jstart <= 36 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :variables), :jm_has, [JR.call(this, :jm_owner, [JR.lget(f, :name)]), JR.str(JR.lget(f, :name)) <> "." <> JR.str(__MODULE__.jm_s(this, 1))]))})
            end
            if jstart <= 37 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(JR.get(this, :variables), :jm_count, [JR.call(this, :jm_owner, [JR.lget(f, :name)]), JR.lget(f, :name)]), 1))})
            end
            if jstart <= 38 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(this, :jm_number, [GDInstructionOperands.jm_unquote(JR.lget(f, :name))]), 1))})
            end
            if jstart <= 39 do
                throw({:jreturn, __MODULE__.jm_copyToArgument(this, JR.lget(f, :name), JR.call(this, :jm_structurePath, [__MODULE__.jm_p(this, 1)]))})
            end
            if jstart <= 40 do
                JR.lset(f, :key, GDInstructionOperands.jm_unquote(JR.lget(f, :name)))
                if !JR.call(JR.get(this, :arguments), :jm_containsKey, [JR.lget(f, :key)]) do
                    throw({:jreturn, false})
                end
                JR.lset(f, :destination, JR.call(this, :jm_structurePath, [__MODULE__.jm_p(this, 1)]))
                JR.call(JR.get(this, :variables), :jm_set, [JR.call(this, :jm_owner, [JR.lget(f, :destination)]), JR.lget(f, :destination), GDInstruction.jm_copyValue(JR.call(JR.get(this, :arguments), :jm_get, [JR.lget(f, :key)]))])
                throw({:jreturn, true})
            end
            if jstart <= 41 do
                JR.call(JR.get(this, :state), :jm_request, [__MODULE__.jm_s(this, 0), __MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2), __MODULE__.jm_s(this, 3), __MODULE__.jm_p(this, 4), __MODULE__.jm_p(this, 5), JR.anew(0, nil)])
                throw({:jreturn, true})
            end
            if jstart <= 42 do
                JR.call(JR.get(this, :state), :jm_unloadStorage, [__MODULE__.jm_s(this, 0)])
                throw({:jreturn, true})
            end
            if jstart <= 43 do
                JR.call(JR.get(this, :game), :jm_positionSound, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))), __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4)])
                throw({:jreturn, true})
            end
            if jstart <= 44 do
                JR.call(JR.get(this, :game), :jm_moveListener, [__MODULE__.jm_n(this, 0), __MODULE__.jm_n(this, 1), __MODULE__.jm_n(this, 2)])
                throw({:jreturn, true})
            end
            if jstart <= 45 do
                JR.lset(f, :globalFlag, JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :game), JR.lget(f, :name)]))
                JR.lset(f, :activeFlag, (if JR.instance_of(JR.lget(f, :globalFlag), Number), do: (JR.call((JR.lget(f, :globalFlag)), :jm_doubleValue, []) != 0), else: JR.call(true, :jm_equals, [JR.lget(f, :globalFlag)])))
                throw({:jreturn, (JR.get(this, :inverted) != ((JR.lget(f, :activeFlag) == (__MODULE__.jm_p(this, 1) == "true"))))})
            end
            if jstart <= 46 do
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :game), JR.lget(f, :name), (__MODULE__.jm_p(this, 1) == "true")])
                throw({:jreturn, true})
            end
            if jstart <= 47 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(JR.get(this, :game), :jm_masterVolume, []), 1))})
            end
            if jstart <= 48 do
                throw({:jreturn, (JR.get(this, :inverted) != GDInstructionOperands.jm_compare(JR.call(JR.get(JR.get(this, :state), :selectedTool), :jm_compareTo, [__MODULE__.jm_s(this, 2)]), __MODULE__.jm_p(this, 1), 0))})
            end
            if jstart <= 49 do
                JR.rput(JR.get(this, :state), :selectedTool, __MODULE__.jm_s(this, 2))
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :button, jitem) end, fn ->
                    JR.call(JR.get(this, :state), :jm_setSwitch, [JR.lget(f, :button), JR.call(JR.get(JR.get(this, :state), :selectedTool), :jm_equals, [JR.call(JR.get(this, :variables), :jm_get, [JR.get(JR.lget(f, :button), :gdObject), "BuildingName"])])])
                end)
                throw({:jreturn, true})
            end
            if jstart <= 50 do
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :button, jitem) end, fn ->
                    if JR.call(JR.get(this, :state), :jm_justSwitched, [JR.lget(f, :button), true]) do
                        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :otherButton, jitem) end, fn ->
                            if (JR.lget(f, :otherButton) != JR.lget(f, :button)) do
                                JR.call(JR.get(this, :state), :jm_setSwitch, [JR.lget(f, :otherButton), false])
                            end
                        end)
                        throw(:jbreak)
                    end
                end)
                JR.rput(JR.get(this, :state), :selectedTool, "None")
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :button, jitem) end, fn ->
                    if JR.call(JR.get(this, :state), :jm_checked, [JR.lget(f, :button)]) do
                        JR.rput(JR.get(this, :state), :selectedTool, JR.str(JR.call(JR.get(this, :variables), :jm_get, [JR.get(JR.lget(f, :button), :gdObject), "BuildingName"])))
                        throw(:jbreak)
                    end
                end)
                throw({:jreturn, true})
            end
            if jstart <= 51 do
                JR.call(JR.get(this, :game), :jm_setMasterVolume, [__MODULE__.jm_adjusted(this, JR.call(JR.get(this, :game), :jm_masterVolume, []), 1)])
                throw({:jreturn, true})
            end
            if jstart <= 52 do
                throw({:jreturn, __MODULE__.jm_adjustAudioChannel(this)})
            end
            if jstart <= 53 do
                JR.lset(f, :playback, JR.call(((if ("SoundChannelPlayingOffset" == JR.get(this, :type)), do: JR.get(JR.get(this, :game), :soundChannels), else: JR.get(JR.get(this, :game), :musicChannels))), :jm_get, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))]))
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, (if (JR.lget(f, :playback) == nil), do: 0, else: (JR.call(JR.get(JR.lget(f, :playback), :player), :jm_getMediaTime, []) / 1000000.0)), 2))})
            end
            if jstart <= 54 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, GDGlobals.jm_pitch(JR.call(JR.get(JR.get(this, :game), :soundChannels), :jm_get, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))])), 2))})
            end
            if jstart <= 55 do
                JR.call(JR.get(this, :game), :jm_stopSoundChannel, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))])
                throw({:jreturn, true})
            end
            if jstart <= 56 do
                JR.call(JR.get(this, :game), :jm_stopMusicChannel, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))])
                throw({:jreturn, true})
            end
            if jstart <= 57 do
                JR.call(JR.get(this, :game), :jm_unloadAllAudio, [JR.get(this, :channels)])
                throw({:jreturn, true})
            end
            if jstart <= 58 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :game), :jm_musicPlaying, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))]))})
            end
            if jstart <= 59 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :game), :jm_musicPaused, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))]))})
            end
            if jstart <= 60 do
                (
                    JR.lset(f, :channel, JR.call(JR.get(JR.get(this, :game), :soundChannels), :jm_get, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))]))
                    throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, (if (JR.lget(f, :channel) == nil), do: (0 * 1.0), else: ((JR.get(JR.lget(f, :channel), :volume) * 1.0) + JR.get(JR.lget(f, :channel), :volumeFraction))), 2))})
                )
            end
            if jstart <= 61 do
                JR.lset(f, :music, JR.call(JR.get(JR.get(this, :game), :musicChannels), :jm_get, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))]))
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, (if (JR.lget(f, :music) == nil), do: (0 * 1.0), else: ((JR.get(JR.lget(f, :music), :volume) * 1.0) + JR.get(JR.lget(f, :music), :volumeFraction))), 2))})
            end
            if jstart <= 62 do
                (
                    JR.lset(f, :created, JR.call(GDDirectories.jm_getInstance(), :jm_makeDirectory, [__MODULE__.jm_s(this, 0)]))
                    if !(__MODULE__.jm_p(this, 1) == "") do
                        JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), __MODULE__.jm_p(this, 1), (if JR.lget(f, :created), do: GDDirectories.jstatic_OK(), else: GDDirectories.jstatic_ERROR())])
                    end
                    throw({:jreturn, JR.lget(f, :created)})
                )
            end
            if jstart <= 63 do
                JR.call(GDScreenshot.jm_getInstance(), :jm_save, [__MODULE__.jm_s(this, 1)])
                throw({:jreturn, true})
            end
            if jstart <= 64 do
                JR.call(JR.get(this, :state), :jm_setLayerVisible, [__MODULE__.jm_s(this, 1), (JR.get(this, :type) == "ShowLayer")])
                throw({:jreturn, true})
            end
            if jstart <= 65 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_layerVisible, [__MODULE__.jm_s(this, 1)]))})
            end
            if jstart <= 66 do
                JR.call(JR.get(ABToGBUtil.jm_getInstance(), :abCanvas), :jm_setTitle, [__MODULE__.jm_s(this, 1)])
                throw({:jreturn, true})
            end
            if jstart <= 67 do
                JR.call(JR.get(this, :util), :jm_setAdaptResolution, [((("yes" == __MODULE__.jm_p(this, 1)) || ("oui" == __MODULE__.jm_p(this, 1))) || (__MODULE__.jm_p(this, 1) == "true")), (if (JR.alength(JR.get(this, :parameters)) >= 4), do: JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))), else: 0), (if (JR.alength(JR.get(this, :parameters)) >= 4), do: JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))), else: 0)])
                throw({:jreturn, true})
            end
            if jstart <= 68 do
                JR.call(JR.get(this, :util), :jm_setResizeMode, [__MODULE__.jm_s(this, 1)])
                throw({:jreturn, true})
            end
            if jstart <= 69 do
                JR.call(GDPointer.jm_getInstance(), :jm_setVisible, [false])
                throw({:jreturn, true})
            end
            if jstart <= 70 do
                JR.call(GDPointer.jm_getInstance(), :jm_setVisible, [true])
                throw({:jreturn, true})
            end
            if jstart <= 71 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :util), :jm_mouseInsideCanvas, []))})
            end
            if jstart <= 72 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(JR.get(this, :state), :jm_cameraLeft, [__MODULE__.jm_s(this, 1)]), 3))})
            end
            if jstart <= 73 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(JR.get(this, :state), :jm_cameraTop, [__MODULE__.jm_s(this, 1)]), 3))})
            end
            if jstart <= 74 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.int32(JR.call(JR.get(this, :state), :jm_cameraLeft, [__MODULE__.jm_s(this, 1)]) + JR.call(JR.get(this, :util), :jm_SceneWindowWidth, [])), 3))})
            end
            if jstart <= 75 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.int32(JR.call(JR.get(this, :state), :jm_cameraTop, [__MODULE__.jm_s(this, 1)]) + JR.call(JR.get(this, :util), :jm_SceneWindowHeight, [])), 3))})
            end
            if jstart <= 76 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(JR.get(JR.get(this, :state), :cameraAngles), :jm_getOrDefault, [__MODULE__.jm_s(this, 3), 0.0]), 1))})
            end
            if jstart <= 77 do
                JR.lset(f, :angleLayer, __MODULE__.jm_s(this, 3))
                JR.lset(f, :previousAngle, JR.call(JR.get(JR.get(this, :state), :cameraAngles), :jm_getOrDefault, [JR.lget(f, :angleLayer), 0.0]))
                JR.lset(f, :angleValue, __MODULE__.jm_n(this, 2))
                jswitch = __MODULE__.jm_p(this, 1)
                cond do
                    jswitch == "+" ->
                        JR.lset(f, :angleValue, (JR.lget(f, :previousAngle) + JR.lget(f, :angleValue)))
                        nil
                    jswitch == "-" ->
                        JR.lset(f, :angleValue, (JR.lget(f, :previousAngle) - JR.lget(f, :angleValue)))
                        nil
                    jswitch == "*" ->
                        JR.lset(f, :angleValue, (JR.lget(f, :previousAngle) * JR.lget(f, :angleValue)))
                        nil
                    jswitch == "/" ->
                        if (JR.lget(f, :angleValue) == 0.0) do
                            throw({:jreturn, false})
                        end
                        JR.lset(f, :angleValue, JR.fdiv(JR.lget(f, :previousAngle), JR.lget(f, :angleValue)))
                        nil
                    jswitch == "=" or jswitch == "" ->
                        nil
                    true ->
                        throw({:jexception, JR.exception("IllegalArgumentException", "Camera rotation operator " <> JR.str(__MODULE__.jm_p(this, 1)))})
                end
                JR.call(JR.get(JR.get(this, :state), :cameraAngles), :jm_put, [JR.lget(f, :angleLayer), JR.lget(f, :angleValue)])
                throw({:jreturn, true})
            end
            if jstart <= 78 do
                JR.call(JR.get(this, :util), :jm_setResolution, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))), JR.int32(JR.d2i(__MODULE__.jm_n(this, 2)))])
                throw({:jreturn, true})
            end
            if jstart <= 79 do
                throw({:jreturn, __MODULE__.jm_followGroup(this)})
            end
            if jstart <= 80 do
                throw({:jreturn, __MODULE__.jm_copyView(this)})
            end
            if jstart <= 81 do
                throw({:jreturn, __MODULE__.jm_travel(this, p_index, p_picked)})
            end
            if jstart <= 82 do
                JR.call(JR.get(JR.get(this, :state), :tweens), :jm_startSceneVariable, [JR.get(this, :scene), JR.get(this, :variables), __MODULE__.jm_s(this, 1), JR.call(this, :jm_structurePath, [__MODULE__.jm_p(this, 2)]), __MODULE__.jm_n(this, 3), __MODULE__.jm_s(this, 4), JR.call(JR.get(this, :state), :jm_sceneTime, []), JR.jround((1000.0 * __MODULE__.jm_n(this, 5)))])
                throw({:jreturn, true})
            end
            if jstart <= 83 do
                JR.call(JR.get(JR.get(this, :state), :tweens), :jm_startCamera, [JR.get(this, :state), __MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 4), (__MODULE__.jm_n(this, 2) - ((JR.call(JR.get(this, :util), :jm_SceneWindowWidth, []) * 1.0) / 2.0)), (__MODULE__.jm_n(this, 3) - ((JR.call(JR.get(this, :util), :jm_SceneWindowHeight, []) * 1.0) / 2.0)), __MODULE__.jm_s(this, 6), JR.jround(__MODULE__.jm_n(this, 5))])
                throw({:jreturn, true})
            end
            if jstart <= 84 do
                JR.call(JR.get(this, :state), :jm_setCameraZoom, [__MODULE__.jm_s(this, 2), __MODULE__.jm_n(this, 1)])
                throw({:jreturn, true})
            end
            if jstart <= 85 do
                throw({:jreturn, __MODULE__.jm_moveCamera(this, true)})
            end
            if jstart <= 86 do
                throw({:jreturn, __MODULE__.jm_moveCamera(this, false)})
            end
            if jstart <= 87 do
                __MODULE__.jm_clampCamera(this)
                throw({:jreturn, true})
            end
            if jstart <= 88 do
                __MODULE__.jm_dragCamera(this)
                throw({:jreturn, true})
            end
            if jstart <= 89 do
                JR.lset(f, :channel, JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))))
                if (JR.lget(f, :channel) >= 0) do
                    JR.call(JR.get(this, :state), :jm_channel, [JR.get(this, :game), JR.lget(f, :channel), JR.get(this, :type), JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))), __MODULE__.jm_n(this, 3)])
                end
                throw({:jreturn, true})
            end
            if jstart <= 90 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.add(JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(JR.get(this, :state), :cameraX), :jm_getOrDefault, [__MODULE__.jm_s(this, 3), 0])), 1))})
            end
            if jstart <= 91 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.add(JR.call(JR.get(this, :util), :jm_MouseY, []), JR.call(JR.get(JR.get(this, :state), :cameraY), :jm_getOrDefault, [__MODULE__.jm_s(this, 3), 0])), 1))})
            end
            if jstart <= 92 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :game), :jm_soundPaused, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))]))})
            end
            if jstart <= 93 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :game), :jm_soundStopped, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))]))})
            end
            if jstart <= 94 do
                JR.lset(f, :soundIndex, JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))))
                throw({:jreturn, (JR.get(this, :inverted) != ((!JR.call(JR.get(this, :game), :jm_soundPaused, [JR.lget(f, :soundIndex)]) && !JR.call(JR.get(this, :game), :jm_soundStopped, [JR.lget(f, :soundIndex)]))))})
            end
            if jstart <= 95 do
                if JR.call(JR.lget(f, :name), :jm_contains, ["["]) do
                    JR.lset(f, :reference, JR.call(this, :jm_structurePath, [JR.lget(f, :name)]))
                    JR.lset(f, :left, (if JR.call(JR.get(this, :variables), :jm_has, [JR.get(this, :scene), JR.lget(f, :reference)]), do: JR.call((JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), JR.lget(f, :reference)])), :jm_doubleValue, []), else: 0))
                    throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.lget(f, :left), 1))})
                end
            end
            if jstart <= 96 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(this, :jm_number, [JR.lget(f, :name)]), 1))})
            end
            if jstart <= 97 do
                JR.lset(f, :stringField, (if JR.call(JR.lget(f, :name), :jm_contains, ["]."]), do: JR.call(this, :jm_structurePath, [JR.lget(f, :name)]), else: JR.lget(f, :name)))
                JR.lset(f, :stringOwner, JR.call(this, :jm_owner, [JR.lget(f, :stringField)]))
                JR.lset(f, :currentText, (if JR.call(JR.get(this, :variables), :jm_has, [JR.lget(f, :stringOwner), JR.lget(f, :stringField)]), do: JR.call(JR.call(JR.get(this, :variables), :jm_get, [JR.lget(f, :stringOwner), JR.lget(f, :stringField)]), :jm_toString, []), else: ""))
                throw({:jreturn, (JR.get(this, :inverted) != GDInstructionOperands.jm_compare(JR.call(JR.lget(f, :currentText), :jm_compareTo, [__MODULE__.jm_s(this, 2)]), __MODULE__.jm_p(this, 1), 0))})
            end
            if jstart <= 98 do
                JR.call(JR.get(this, :variables), :jm_set, [JR.call(this, :jm_owner, [JR.lget(f, :name)]), (if JR.call(JR.lget(f, :name), :jm_contains, ["]."]), do: JR.call(this, :jm_structurePath, [JR.lget(f, :name)]), else: JR.lget(f, :name)), __MODULE__.jm_s(this, 2)])
                throw({:jreturn, true})
            end
            if jstart <= 99 do
                JR.lset(f, :serialized, __MODULE__.jm_s(this, 0))
                if (JR.lget(f, :serialized) == "") do
                    throw({:jreturn, false})
                end
                JR.lset(f, :parsed, JSONObject.jnew(JR.lget(f, :serialized)))
                JR.lset(f, :destinationPath, __MODULE__.jm_p(this, 1))
                JR.lset(f, :destinationOwner, (if (JR.get(this, :type) == "JSONToVariableStructure2"), do: JR.get(this, :scene), else: JR.get(this, :game)))
                if JR.call(JR.get(this, :variables), :jm_has, [JR.lget(f, :destinationOwner), JR.lget(f, :destinationPath)]) do
                    __MODULE__.jm_readStructure(this, JR.call(JR.get(this, :variables), :jm_get, [JR.lget(f, :destinationOwner), JR.lget(f, :destinationPath)]), JR.lget(f, :parsed))
                else
                    JR.call(JR.get(this, :variables), :jm_set, [JR.lget(f, :destinationOwner), JR.lget(f, :destinationPath), __MODULE__.jm_jsonValue(this, JR.lget(f, :parsed))])
                end
                throw({:jreturn, true})
            end
            if jstart <= 100 do
                JR.lset(f, :globalTextPath, JR.call(this, :jm_structurePath, [JR.lget(f, :name)]))
                JR.lset(f, :fieldDot, JR.index_of(JR.lget(f, :globalTextPath), ?.))
                JR.lset(f, :rootField, (if (JR.lget(f, :fieldDot) > 0), do: JR.substring(JR.lget(f, :globalTextPath), 0, JR.lget(f, :fieldDot)), else: JR.lget(f, :globalTextPath)))
                if (JR.call(JR.get(JR.get(this, :game), :implicitStructureStrings), :jm_containsKey, [JR.lget(f, :globalTextPath)]) || !JR.call(JR.get(this, :variables), :jm_has, [JR.get(this, :game), JR.lget(f, :rootField)])) do
                    JR.call(JR.get(JR.get(this, :game), :implicitStructureStrings), :jm_put, [JR.lget(f, :globalTextPath), __MODULE__.jm_s(this, 2)])
                    throw({:jreturn, true})
                end
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :game), JR.lget(f, :globalTextPath), __MODULE__.jm_s(this, 2)])
                throw({:jreturn, true})
            end
            if jstart <= 101 do
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :game), JR.lget(f, :name), __MODULE__.jm_adjusted(this, JR.call(this, :jm_numericVariable, [JR.get(this, :game), JR.lget(f, :name)]), 1)])
                throw({:jreturn, true})
            end
            if jstart <= 102 do
                JR.lset(f, :textPath, JR.call(this, :jm_structurePath, [JR.lget(f, :name)]))
                JR.lset(f, :textPrefix, (if (("+" == __MODULE__.jm_p(this, 1)) && JR.call(JR.get(this, :variables), :jm_has, [JR.get(this, :scene), JR.lget(f, :textPath)])), do: JR.str(JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), JR.lget(f, :textPath)])), else: ""))
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), JR.lget(f, :textPath), JR.str(JR.lget(f, :textPrefix)) <> JR.str(__MODULE__.jm_s(this, 2))])
                throw({:jreturn, true})
            end
            if jstart <= 103 do
                JR.lset(f, :numericPath, JR.call(this, :jm_structurePath, [JR.lget(f, :name)]))
                JR.lset(f, :next, __MODULE__.jm_n(this, 2))
                JR.lset(f, :accumulate, (JR.call(__MODULE__.jm_p(this, 2), :jm_contains, ["TimeDelta("]) && ((("+" == __MODULE__.jm_p(this, 1)) || ("-" == __MODULE__.jm_p(this, 1))))))
                JR.lset(f, :stored, (if (("=" == __MODULE__.jm_p(this, 1)) || !JR.call(JR.get(this, :variables), :jm_has, [JR.get(this, :scene), JR.lget(f, :numericPath)])), do: 0, else: JR.call((JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), JR.lget(f, :numericPath)])), :jm_doubleValue, [])))
                JR.lset(f, :prior, (if JR.lget(f, :accumulate), do: JR.add(JR.lget(f, :stored), JR.call(JR.get(JR.get(this, :state), :sceneFractions), :jm_getOrDefault, [JR.lget(f, :numericPath), 0.0])), else: JR.lget(f, :stored)))
                JR.lset(f, :result, 0.0)
                jswitch = __MODULE__.jm_p(this, 1)
                cond do
                    jswitch == "+" ->
                        JR.lset(f, :result, (JR.lget(f, :prior) + JR.lget(f, :next)))
                        nil
                    jswitch == "-" ->
                        JR.lset(f, :result, (JR.lget(f, :prior) - JR.lget(f, :next)))
                        nil
                    jswitch == "*" ->
                        JR.lset(f, :result, (JR.lget(f, :prior) * JR.lget(f, :next)))
                        nil
                    jswitch == "/" ->
                        JR.lset(f, :result, JR.fdiv(JR.lget(f, :prior), JR.lget(f, :next)))
                        nil
                    true ->
                        JR.lset(f, :result, JR.lget(f, :next))
                end
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), JR.lget(f, :numericPath), JR.lget(f, :result)])
                if (JR.call(__MODULE__.jm_p(this, 2), :jm_contains, [".DraggableSliderControl::"]) || (((("=" == __MODULE__.jm_p(this, 1)) && ((JR.call(__MODULE__.jm_p(this, 2), :jm_contains, ["/"]) || JR.call(__MODULE__.jm_p(this, 2), :jm_contains, ["ExtendedMath::"])))) && (JR.lget(f, :result) != JR.rint(JR.lget(f, :result)))))) do
                    JR.call(JR.get(JR.get(this, :state), :sliderNumbers), :jm_put, [JR.lget(f, :numericPath), JR.lget(f, :result)])
                else
                    JR.call(JR.get(JR.get(this, :state), :sliderNumbers), :jm_remove, [JR.lget(f, :numericPath)])
                end
                if JR.lget(f, :accumulate) do
                    JR.lset(f, :written, JR.call((JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), JR.lget(f, :numericPath)])), :jm_doubleValue, []))
                    JR.call(JR.get(JR.get(this, :state), :sceneFractions), :jm_put, [JR.lget(f, :numericPath), (JR.lget(f, :result) - JR.lget(f, :written))])
                else
                    JR.call(JR.get(JR.get(this, :state), :sceneFractions), :jm_remove, [JR.lget(f, :numericPath)])
                end
                throw({:jreturn, true})
            end
            if jstart <= 104 do
                if (JR.call(JR.lget(f, :name), :jm_contains, ["]."]) && (JR.index_of(JR.lget(f, :name), ?[) > 0)) do
                    JR.lset(f, :field, JR.call(this, :jm_structurePath, [JR.lget(f, :name)]))
                    JR.lset(f, :root, JR.call(this, :jm_owner, [JR.lget(f, :field)]))
                    JR.lset(f, :priorChildValue, (if ("=" == __MODULE__.jm_p(this, 1)), do: (0 * 1.0), else: JR.call(this, :jm_numericVariable, [JR.lget(f, :root), JR.lget(f, :field)])))
                    JR.call(JR.get(this, :variables), :jm_set, [JR.lget(f, :root), JR.lget(f, :field), __MODULE__.jm_adjusted(this, JR.lget(f, :priorChildValue), 1)])
                    throw({:jreturn, true})
                end
                if ((((JR.call(JR.lget(f, :name), :jm_contains, ["."]) && !String.starts_with?(JR.lget(f, :name), "this.")) && JR.call(JR.get(this, :variables), :jm_has, [JR.call(this, :jm_owner, [JR.lget(f, :name)]), JR.substring(JR.lget(f, :name), 0, JR.index_of(JR.lget(f, :name), ?.))]))) || ((((JR.index_of(JR.lget(f, :name), ?[) > 0) && String.ends_with?(JR.lget(f, :name), "]")) && JR.call(JR.get(this, :variables), :jm_has, [JR.call(this, :jm_owner, [JR.lget(f, :name)]), JR.substring(JR.lget(f, :name), 0, JR.index_of(JR.lget(f, :name), ?[))])))) do
                    JR.lset(f, :path, JR.call(this, :jm_structurePath, [JR.lget(f, :name)]))
                    JR.lset(f, :variableOwner, JR.call(this, :jm_owner, [JR.lget(f, :path)]))
                    JR.lset(f, :oldValue, (if ("=" == __MODULE__.jm_p(this, 1)), do: (0 * 1.0), else: JR.call(this, :jm_numericVariable, [JR.lget(f, :variableOwner), JR.lget(f, :path)])))
                    JR.call(JR.get(this, :variables), :jm_set, [JR.lget(f, :variableOwner), JR.lget(f, :path), __MODULE__.jm_adjusted(this, JR.lget(f, :oldValue), 1)])
                    throw({:jreturn, true})
                end
                if (("=" == __MODULE__.jm_p(this, 1)) && JR.call(JR.get(this, :variables), :jm_has, [JR.call(this, :jm_owner, [JR.lget(f, :name)]), JR.lget(f, :name)])) do
                    JR.call(JR.get(this, :variables), :jm_set, [JR.call(this, :jm_owner, [JR.lget(f, :name)]), JR.lget(f, :name), __MODULE__.jm_n(this, 2)])
                    throw({:jreturn, true})
                end
                JR.lset(f, :previous, JR.call(JR.get(JR.get(this, :state), :eventNumbers), :jm_getOrDefault, [JR.lget(f, :name), 0.0]))
                JR.lset(f, :operand, __MODULE__.jm_n(this, 2))
                jswitch = __MODULE__.jm_p(this, 1)
                cond do
                    jswitch == "+" ->
                        JR.call(JR.get(JR.get(this, :state), :eventNumbers), :jm_put, [JR.lget(f, :name), (JR.lget(f, :previous) + JR.lget(f, :operand))])
                        nil
                    jswitch == "-" ->
                        JR.call(JR.get(JR.get(this, :state), :eventNumbers), :jm_put, [JR.lget(f, :name), (JR.lget(f, :previous) - JR.lget(f, :operand))])
                        nil
                    jswitch == "*" ->
                        JR.call(JR.get(JR.get(this, :state), :eventNumbers), :jm_put, [JR.lget(f, :name), (JR.lget(f, :previous) * JR.lget(f, :operand))])
                        nil
                    jswitch == "/" ->
                        JR.call(JR.get(JR.get(this, :state), :eventNumbers), :jm_put, [JR.lget(f, :name), JR.fdiv(JR.lget(f, :previous), JR.lget(f, :operand))])
                        nil
                    true ->
                        JR.call(JR.get(JR.get(this, :state), :eventNumbers), :jm_put, [JR.lget(f, :name), JR.lget(f, :operand)])
                end
                throw({:jreturn, true})
            end
            if jstart <= 105 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_pinching, []))})
            end
            if jstart <= 106 do
                JR.lset(f, :horizontal, (JR.get(this, :type) == "TouchX"))
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.int32(JR.call(JR.get(this, :state), :jm_touchCoordinate, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))), JR.lget(f, :horizontal)]) + ((if JR.lget(f, :horizontal), do: JR.call(JR.get(this, :state), :jm_cameraLeft, [__MODULE__.jm_s(this, 4)]), else: JR.call(JR.get(this, :state), :jm_cameraTop, [__MODULE__.jm_s(this, 4)])))), 2))})
            end
            if jstart <= 107 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_ended, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))]))})
            end
            if jstart <= 108 do
                JR.lset(f, :touchScreenFactory, TouchScreenFactory.jm_getInstance())
                throw({:jreturn, (JR.get(this, :inverted) != ((JR.call(JR.lget(f, :touchScreenFactory), :jm_isTouch, []) && ((!JR.call(GDConfig.jm_getInstance(), :jm_isFingerControls, []) || (JR.call(JR.lget(f, :touchScreenFactory), :jm_getTouchScreenType, []) != JR.get(TouchScreenTypesFactory.jm_getInstance(), :NOTOUCH)))))))})
            end
            if jstart <= 109 do
                throw({:jreturn, JR.get(this, :inverted)})
            end
            if jstart <= 110 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_anyKeyReleased, []))})
            end
            if jstart <= 111 do
                JR.call(JR.get(JR.get(this, :state), :voiceRecognition), :jm_listen, [__MODULE__.jm_s(this, 1)])
                throw({:jreturn, true})
            end
            if jstart <= 112 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(JR.get(this, :state), :voiceRecognition), :jm_success, []))})
            end
            if jstart <= 113 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(JR.get(this, :state), :voiceRecognition), :jm_failed, []))})
            end
            if jstart <= 114 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_buttonHeld, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))), ""]))})
            end
            if jstart <= 115 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_buttonReleased, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))), __MODULE__.jm_s(this, 2)]))})
            end
            if jstart <= 116 do
                throw({:jreturn, (JR.get(this, :inverted) != GDInstructionOperands.jm_compare(JR.call(JR.get(this, :state), :jm_touchStick, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))), __MODULE__.jm_s(this, 4), String.ends_with?(JR.get(this, :type), "StickAngle")]), __MODULE__.jm_p(this, 1), __MODULE__.jm_n(this, 2)))})
            end
            if jstart <= 117 do
                throw({:jreturn, (JR.get(this, :inverted) != GDInstructionOperands.jm_compare(JR.call(JR.get(this, :state), :jm_stick, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))), __MODULE__.jm_s(this, 4), false]), __MODULE__.jm_p(this, 1), __MODULE__.jm_n(this, 2)))})
            end
            if jstart <= 118 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_gamepadJustPressed, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))), __MODULE__.jm_s(this, 2)]))})
            end
            if jstart <= 119 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_anyGamepadButtonReleased, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))]))})
            end
            if jstart <= 120 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_touchBeganOnSide, [JR.call("Left", :jm_equalsIgnoreCase, [__MODULE__.jm_s(this, 2)]), JR.call(JR.get(this, :util), :jm_SceneWindowWidth, [])]))})
            end
            if jstart <= 121 do
                (
                    JR.lset(f, :end, JR.int32(JR.alength(JR.get(this, :parameters)) - 1))
                    JR.lset(f, :animationIndex, JR.parse_integer(__MODULE__.jm_p(this, JR.lget(f, :end)), 10, 32))
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                    JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :player, jitem) end, fn ->
                        if (!JR.call(JR.get(JR.get(this, :state), :platforms), :jm_grounded, [JR.lget(f, :player)]) || !(__MODULE__.jm_p(this, JR.lget(f, :animationIndex)) == JR.call(JR.get(JR.lget(f, :player), :gdObject), :jm_getAnimationFromIndex, [JR.get(JR.get(JR.lget(f, :player), :gdObject), :animation)]))) do
                            throw(:jcontinue)
                        end
                        JR.lset(f, :frame, JR.call(JR.call(JR.lget(f, :player), :jm_getIndexedAnimationInterface, []), :jm_getFrame, []))
                        (jloop_n161810 = fn jloop_n161810, l_i ->
                          if (l_i < JR.lget(f, :end)) do
                            if (JR.lget(f, :frame) == JR.parse_integer(__MODULE__.jm_p(this, l_i), 10, 32)) do
                                throw({:jreturn, !JR.get(this, :inverted)})
                            end
                            jloop_n161810.(jloop_n161810, JR.int32(l_i + 1))
                          end
                        end
                        jloop_n161810.(jloop_n161810, JR.int32(JR.lget(f, :animationIndex) + 1)))
                    end)
                    throw({:jreturn, JR.get(this, :inverted)})
                )
            end
            if jstart <= 122 do
                JR.call(JR.get(JR.get(this, :state), :relativePointer), :jm_request, [JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])])
                throw({:jreturn, true})
            end
            if jstart <= 123 do
                JR.call(JR.get(JR.get(this, :state), :relativePointer), :jm_exit, [])
                throw({:jreturn, true})
            end
            if jstart <= 124 do
                throw({:jreturn, JR.get(this, :inverted)})
            end
            if jstart <= 125 do
                throw({:jreturn, !JR.get(this, :inverted)})
            end
            if jstart <= 126 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(JR.get(this, :state), :relativePointer), :jm_active, []))})
            end
            if jstart <= 127 do
                JR.call(JR.get(JR.get(this, :state), :relativePointer), :jm_hover, [JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])])
                throw({:jreturn, (JR.get(this, :inverted) != (((JR.get(JR.get(JR.get(this, :state), :relativePointer), :dx) != 0.0) || (JR.get(JR.get(JR.get(this, :state), :relativePointer), :dy) != 0.0))))})
            end
            if jstart <= 128 do
                JR.call(JR.get(JR.get(this, :state), :relativePointer), :jm_hover, [JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])])
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, (if String.ends_with?(JR.get(this, :type), "MovementX"), do: JR.get(JR.get(JR.get(this, :state), :relativePointer), :dx), else: JR.get(JR.get(JR.get(this, :state), :relativePointer), :dy)), 1))})
            end
            if jstart <= 129 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.get(JR.get(JR.get(this, :state), :relativePointer), :touchSpeed), 1))})
            end
            if jstart <= 130 do
                JR.put(JR.get(JR.get(this, :state), :relativePointer), :dx, __MODULE__.jm_adjusted(this, JR.get(JR.get(JR.get(this, :state), :relativePointer), :dx), 1))
                throw({:jreturn, true})
            end
            if jstart <= 131 do
                JR.put(JR.get(JR.get(this, :state), :relativePointer), :dy, __MODULE__.jm_adjusted(this, JR.get(JR.get(JR.get(this, :state), :relativePointer), :dy), 1))
                throw({:jreturn, true})
            end
            if jstart <= 132 do
                JR.put(JR.get(JR.get(this, :state), :relativePointer), :touchSpeed, __MODULE__.jm_adjusted(this, JR.get(JR.get(JR.get(this, :state), :relativePointer), :touchSpeed), 1))
                throw({:jreturn, true})
            end
            if jstart <= 133 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_cursorMoving, [JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])]))})
            end
            if jstart <= 134 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_cursorStill, [JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, []), __MODULE__.jm_n(this, 1)]))})
            end
            if jstart <= 135 do
                throw({:jreturn, (JR.get(this, :inverted) != !JR.call(JR.call(JR.get(this, :state), :jm_gamepadType, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))]), :jm_isEmpty, []))})
            end
            if jstart <= 136 do
                (
                    JR.lset(f, :controllerPlayer, __MODULE__.jm_n(this, 1))
                    JR.lset(f, :controllerType, __MODULE__.jm_s(this, 2))
                    if ((((JR.lget(f, :controllerPlayer) < 1.0) || (JR.lget(f, :controllerPlayer) > 5.0)) || (JR.lget(f, :controllerPlayer) != (JR.int32(JR.d2i(JR.lget(f, :controllerPlayer))) * 1.0))) || (JR.lget(f, :controllerType) == "")) do
                        throw({:jreturn, JR.get(this, :inverted)})
                    end
                    JR.lset(f, :controllerName, JR.call(JR.get(this, :state), :jm_gamepadType, [JR.int32(JR.d2i(JR.lget(f, :controllerPlayer)))]))
                    JR.lset(f, :length, JR.string_length(JR.lget(f, :controllerType)))
                    (jloop_n163815 = fn jloop_n163815, l_offset ->
                      if (l_offset <= JR.int32(JR.string_length(JR.lget(f, :controllerName)) - JR.lget(f, :length))) do
                        if JR.call(JR.lget(f, :controllerName), :jm_regionMatches, [true, l_offset, JR.lget(f, :controllerType), 0, JR.lget(f, :length)]) do
                            throw({:jreturn, !JR.get(this, :inverted)})
                        end
                        jloop_n163815.(jloop_n163815, JR.int32(l_offset + 1))
                      end
                    end
                    jloop_n163815.(jloop_n163815, 0))
                    throw({:jreturn, JR.get(this, :inverted)})
                )
            end
            if jstart <= 137 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_held, [__MODULE__.jm_s(this, 3)]))})
            end
            if jstart <= 138 do
                if (JR.call(JR.get(this, :state), :jm_gamepadCount, []) > 0) do
                    throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_buttonHeld, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))), __MODULE__.jm_s(this, 2)]))})
                end
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_held, [__MODULE__.jm_s(this, 2)]))})
            end
            if jstart <= 139 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_held, [__MODULE__.jm_s(this, 2)]))})
            end
            if jstart <= 140 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_justPressed, ["Escape"]))})
            end
            if jstart <= 141 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_held, [__MODULE__.jm_s(this, 1)]))})
            end
            if jstart <= 142 do
                JR.call(JR.get(JR.get(this, :state), :vibration), :jm_start, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 0)))])
                throw({:jreturn, true})
            end
            if jstart <= 143 do
                JR.call(JR.get(JR.get(this, :state), :vibration), :jm_startPattern, [__MODULE__.jm_s(this, 0)])
                throw({:jreturn, true})
            end
            if jstart <= 144 do
                JR.call(JR.get(JR.get(this, :state), :saves), :jm_configure, [__MODULE__.jm_p(this, 1), (JR.call("yes", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 2)]) || (__MODULE__.jm_p(this, 2) == "true")), __MODULE__.jm_s(this, 3)])
                throw({:jreturn, true})
            end
            if jstart <= 145 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(JR.get(this, :state), :saves), :jm_completed, [String.starts_with?(JR.get(this, :type), "SaveState::Save"), String.ends_with?(JR.get(this, :type), "Succeeded"), JR.call(JR.get(this, :state), :jm_frameIndex, [])]))})
            end
            if jstart <= 146 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(JR.get(JR.get(this, :state), :saves), :jm_elapsed, [String.ends_with?(JR.get(this, :type), "Save"), JR.call(JR.get(this, :state), :jm_sceneTime, [])]), 1))})
            end
            if jstart <= 147 do
                JR.call(JR.get(this, :state), :jm_listenForOrientation, [true])
                throw({:jreturn, true})
            end
            if jstart <= 148 do
                JR.call(JR.get(this, :state), :jm_listenForOrientation, [false])
                throw({:jreturn, true})
            end
            if jstart <= 149 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_orientationActive, []))})
            end
            if jstart <= 150 do
                JR.call(JR.get(JR.get(this, :state), :vibration), :jm_stop, [])
                throw({:jreturn, true})
            end
            if jstart <= 151 do
                JR.call(JR.get(this, :state), :jm_resetTimer, [__MODULE__.jm_s(this, 1)])
                throw({:jreturn, true})
            end
            if jstart <= 152 do
                (
                    JR.lset(f, :requireHit, (JR.get(this, :type) == "AnyCollisionPoint"))
                    JR.lset(f, :pointX, __MODULE__.jm_n(this, 1))
                    JR.lset(f, :pointY, __MODULE__.jm_n(this, 2))
                    JR.call(this, :jm_collect, [JR.lget(f, :name), JR.get(this, :selection)])
                    JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
                        if (!JR.call(JR.lget(f, :candidate), :jm_isDestroyed, []) && JR.call(JR.get(JR.get(this, :state), :platforms), :jm_contains, [JR.lget(f, :candidate), JR.int32(JR.jround(JR.add(JR.lget(f, :pointX), (JR.get(this, :originX) * JR.jabs(JR.get(JR.get(JR.lget(f, :candidate), :gdObject), :scaleX)))))), JR.int32(JR.jround(JR.add(JR.lget(f, :pointY), (JR.get(this, :originY) * JR.jabs(JR.get(JR.get(JR.lget(f, :candidate), :gdObject), :scaleY))))))])) do
                            throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :requireHit))})
                        end
                    end)
                    throw({:jreturn, (JR.get(this, :inverted) == JR.lget(f, :requireHit))})
                )
            end
            if jstart <= 153 do
                JR.lset(f, :matchRequired, (JR.get(this, :type) == "CursorOnAny"))
                JR.lset(f, :visibleOnly, (JR.get(this, :type) == "NoCursorOnVisibleObject"))
                JR.call(this, :jm_collect, [JR.lget(f, :name), JR.get(this, :selection)])
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
                    if (JR.lget(f, :visibleOnly) && !JR.call(JR.lget(f, :candidate), :jm_isVisible, [])) do
                        throw(:jcontinue)
                    end
                    if (!JR.call(JR.lget(f, :candidate), :jm_isDestroyed, []) && JR.call(JR.get(this, :state), :jm_overPointer, [JR.lget(f, :candidate), JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])])) do
                        throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :matchRequired))})
                    end
                end)
                throw({:jreturn, (JR.get(this, :inverted) == JR.lget(f, :matchRequired))})
            end
            if jstart <= 154 do
                JR.call(this, :jm_collect, [JR.lget(f, :name), JR.get(this, :selection)])
                JR.lset(f, :joystickPressed, false)
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :joystick, jitem) end, fn ->
                    if JR.call(JR.get(this, :state), :jm_pressing, [JR.lget(f, :joystick)]) do
                        JR.lset(f, :joystickPressed, true)
                        throw(:jbreak)
                    end
                end)
                throw({:jreturn, (JR.get(this, :inverted) != ((if ("NoJoystickPressed" == JR.get(this, :type)), do: !JR.lget(f, :joystickPressed), else: JR.lget(f, :joystickPressed))))})
            end
            if jstart <= 155 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_pointerDown, [__MODULE__.jm_s(this, 1)]))})
            end
            if jstart <= 156 do
                JR.rput(JR.get(JR.get(this, :state), :swipe), :enabled, (__MODULE__.jm_p(this, 1) == "true"))
                if !JR.get(JR.get(JR.get(this, :state), :swipe), :enabled) do
                    JR.rput(JR.get(JR.get(this, :state), :swipe), :active, false)
                end
                throw({:jreturn, true})
            end
            if jstart <= 157 do
                JR.rput(JR.get(JR.get(this, :state), :swipe), :layer, __MODULE__.jm_s(this, 2))
                throw({:jreturn, true})
            end
            if jstart <= 158 do
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                if JR.get(JR.get(JR.get(this, :state), :swipe), :active) do
                    JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :painter, jitem) end, fn ->
                        if JR.instance_of(JR.get(JR.lget(f, :painter), :primitiveDrawing), GDPrimitiveDrawing) do
                            JR.lset(f, :swipe, JR.get(JR.get(this, :state), :swipe))
                            JR.call((JR.get(JR.lget(f, :painter), :primitiveDrawing)), :jm_draw, [false, (JR.get(JR.lget(f, :swipe), :x) - JR.call(JR.lget(f, :painter), :jm_getXP, [])), (JR.get(JR.lget(f, :swipe), :y) - JR.call(JR.lget(f, :painter), :jm_getYP, [])), (JR.get(JR.lget(f, :swipe), :lastX) - JR.call(JR.lget(f, :painter), :jm_getXP, [])), (JR.get(JR.lget(f, :swipe), :lastY) - JR.call(JR.lget(f, :painter), :jm_getYP, [])), JR.int32(JR.d2i(__MODULE__.jm_n(this, 2)))])
                        end
                    end)
                end
                throw({:jreturn, true})
            end
            if jstart <= 159 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.get(JR.get(JR.get(this, :state), :swipe), :active))})
            end
            if jstart <= 160 do
                throw({:jreturn, (JR.get(this, :inverted) != ((JR.call(JR.get(this, :state), :jm_frameIndex, []) == JR.get(JR.get(JR.get(this, :state), :swipe), :endFrame))))})
            end
            if jstart <= 161 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(JR.get(this, :state), :swipe), :jm_direction, [__MODULE__.jm_s(this, 1)]))})
            end
            if jstart <= 162 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(JR.get(JR.get(this, :state), :swipe), :jm_value, [JR.get(this, :type), JR.call(JR.get(this, :state), :jm_sceneTime, [])]), 1))})
            end
            if jstart <= 163 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_anyKeyPressed, []))})
            end
            if jstart <= 164 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(this, :jm_countInstances, [JR.lget(f, :name), (JR.alength(JR.get(this, :instanceFilters)) > 0)]), 1))})
            end
            if jstart <= 165 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_justReleased, [__MODULE__.jm_s(this, 1)]))})
            end
            if jstart <= 166 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_pointerReleased, [__MODULE__.jm_s(this, 1)]))})
            end
            if jstart <= 167 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_changeGravityY, [this])
                throw({:jreturn, true})
            end
            if jstart <= 168 do
                throw({:jreturn, (JR.get(this, :inverted) != ((JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_jointValue, [JR.substring(JR.get(this, :type), JR.string_length("Physics2::")), JR.int32(JR.d2i(__MODULE__.jm_n(this, 2)))]) != 0.0)))})
            end
            if jstart <= 169 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_adjustJoint, [JR.get(this, :type), this])
                throw({:jreturn, true})
            end
            if jstart <= 170 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_gravity, [__MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3)])
                throw({:jreturn, true})
            end
            if jstart <= 171 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_timeScale, [__MODULE__.jm_n(this, 2)])
                throw({:jreturn, true})
            end
            if jstart <= 172 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_reactionForce, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 2)))]), 3))})
            end
            if jstart <= 173 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_target, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4)])
                throw({:jreturn, true})
            end
            if jstart <= 174 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_remove, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 2)))])
                throw({:jreturn, true})
            end
            if jstart <= 175 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.get(JR.get(this, :state), :touchStarted))})
            end
            if jstart <= 176 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_justPressed, [__MODULE__.jm_s(this, 1)]))})
            end
            if jstart <= 177 do
                if JR.call(JR.lget(f, :name), :jm_contains, ["."]) do
                    JR.lset(f, :booleanOwner, JR.call(this, :jm_owner, [JR.lget(f, :name)]))
                    JR.lset(f, :current, (JR.call(JR.get(this, :variables), :jm_has, [JR.lget(f, :booleanOwner), JR.lget(f, :name)]) && JR.call(true, :jm_equals, [JR.call(JR.get(this, :variables), :jm_get, [JR.lget(f, :booleanOwner), JR.lget(f, :name)])])))
                    JR.call(JR.get(this, :variables), :jm_set, [JR.lget(f, :booleanOwner), JR.lget(f, :name), (if ("Toggle" == __MODULE__.jm_p(this, 1)), do: !JR.lget(f, :current), else: (__MODULE__.jm_p(this, 1) == "true"))])
                    throw({:jreturn, true})
                end
                JR.call(JR.get(JR.get(this, :state), :eventNumbers), :jm_put, [JR.lget(f, :name), (if (__MODULE__.jm_p(this, 1) == "true"), do: 1.0, else: 0.0)])
                throw({:jreturn, true})
            end
            if jstart <= 178 do
                if JR.call(JR.lget(f, :name), :jm_contains, ["."]) do
                    JR.lset(f, :booleanOwner, JR.call(this, :jm_owner, [JR.lget(f, :name)]))
                    JR.lset(f, :current, (JR.call(JR.get(this, :variables), :jm_has, [JR.lget(f, :booleanOwner), JR.lget(f, :name)]) && JR.call(true, :jm_equals, [JR.call(JR.get(this, :variables), :jm_get, [JR.lget(f, :booleanOwner), JR.lget(f, :name)])])))
                    throw({:jreturn, (JR.get(this, :inverted) != ((JR.lget(f, :current) == (__MODULE__.jm_p(this, 1) == "true"))))})
                end
                throw({:jreturn, (JR.get(this, :inverted) != ((((JR.call(JR.get(JR.get(this, :state), :eventNumbers), :jm_getOrDefault, [JR.lget(f, :name), 0.0]) != 0)) == (__MODULE__.jm_p(this, 1) == "true"))))})
            end
            if jstart <= 179 do
                (
                    JR.lset(f, :variable, JR.call(this, :jm_structurePath, [JR.lget(f, :name)]))
                    JR.lset(f, :value, (if JR.call(JR.get(this, :variables), :jm_has, [JR.get(this, :game), JR.lget(f, :variable)]), do: JR.str(JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :game), JR.lget(f, :variable)])), else: JR.call(JR.get(JR.get(this, :game), :implicitStructureStrings), :jm_getOrDefault, [JR.lget(f, :variable), ""])))
                    throw({:jreturn, (JR.get(this, :inverted) != GDInstructionOperands.jm_compare(JR.call(JR.lget(f, :value), :jm_compareTo, [__MODULE__.jm_s(this, 2)]), __MODULE__.jm_p(this, 1), 0))})
                )
            end
            if jstart <= 180 do
                if (String.ends_with?(JR.lget(f, :name), ".ObjectName()") && JR.call(JR.get(this, :state), :jm_hasPointerInput, [])) do
                    JR.call(this, :jm_collect, [JR.substring(JR.lget(f, :name), 0, JR.int32(JR.string_length(JR.lget(f, :name)) - JR.string_length(".ObjectName()"))), JR.get(this, :selection)])
                    JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
                        if (((JR.call(JR.get(this, :state), :jm_pressing, [JR.lget(f, :candidate)]) || JR.call(JR.get(this, :state), :jm_clicked, [JR.lget(f, :candidate)]))) && GDInstructionOperands.jm_compare(JR.call(JR.get(JR.get(JR.lget(f, :candidate), :gdObject), :name), :jm_compareTo, [__MODULE__.jm_s(this, 2)]), __MODULE__.jm_p(this, 1), 0)) do
                            throw({:jreturn, !JR.get(this, :inverted)})
                        end
                    end)
                    throw({:jreturn, JR.get(this, :inverted)})
                end
                throw({:jreturn, (JR.get(this, :inverted) != GDInstructionOperands.jm_compare(JR.call(__MODULE__.jm_s(this, 0), :jm_compareTo, [__MODULE__.jm_s(this, 2)]), __MODULE__.jm_p(this, 1), 0))})
            end
            if jstart <= 181 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_timerPaused, [__MODULE__.jm_s(this, 1)]))})
            end
            if jstart <= 182 do
                JR.call(JR.get(this, :state), :jm_pauseTimer, [__MODULE__.jm_s(this, 1), true])
                throw({:jreturn, true})
            end
            if jstart <= 183 do
                JR.call(JR.get(this, :state), :jm_pauseTimer, [__MODULE__.jm_s(this, 1), false])
                throw({:jreturn, true})
            end
            if jstart <= 184 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_repeatEvery, [__MODULE__.jm_s(this, 1), __MODULE__.jm_n(this, 2)]))})
            end
            if jstart <= 185 do
                throw({:jreturn, (JR.get(this, :inverted) != ((JR.call(JR.get(this, :state), :jm_timerSeconds, [__MODULE__.jm_s(this, 2)]) >= __MODULE__.jm_n(this, 1))))})
            end
            if jstart <= 186 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.call(JR.get(this, :state), :jm_justReleased, [__MODULE__.jm_s(this, 1)]))})
            end
            if jstart <= 187 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(JR.get(this, :state), :jm_timerSeconds, [__MODULE__.jm_s(this, 1)]), 2))})
            end
            if jstart <= 188 do
                JR.lset(f, :item, __MODULE__.jm_s(this, 2))
                JR.lset(f, :itemCount, "Inventories." <> JR.str(__MODULE__.jm_s(this, 1)) <> "." <> JR.str(JR.lget(f, :item)) <> ".Count")
                throw({:jreturn, (JR.get(this, :inverted) != (((!(JR.lget(f, :item) == "") && JR.call(JR.get(this, :variables), :jm_has, [JR.get(this, :scene), JR.lget(f, :itemCount)])) && (JR.call((JR.call(JR.get(this, :variables), :jm_get, [JR.get(this, :scene), JR.lget(f, :itemCount)])), :jm_doubleValue, []) > 0))))})
            end
            if jstart <= 189 do
                throw({:jreturn, JR.call(JR.call(JR.get(this, :behaviorExpressions), :jm_get, [JR.get(this, :type)]), :jm_processExtensionParams, [JR.afrom(["", __MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2)]), JR.anew(3, 0, "I"), JR.anew(3, 0, "J"), JR.anew(3, 0.0, "F")])})
            end
            if jstart <= 190 do
                (
                    JR.lset(f, :first, (if (JR.get(this, :type) == "Sticker::IsStuck"), do: 1, else: 0))
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, JR.lget(f, :first)), JR.get(this, :selection)])
                    JR.lset(f, :parents, J.ArrayList.jnew())
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, JR.int32(JR.lget(f, :first) + 2)), JR.lget(f, :parents)])
                    if (JR.get(this, :resultNode) >= 0) do
                        JR.lset(f, :matches, JR.call(JR.get(this, :state), :jm_picks, [JR.get(this, :resultNode)]))
                        JR.call(JR.lget(f, :matches), :jm_reset, [])
                        JR.lset(f, :found, false)
                        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :child, jitem) end, fn ->
                            JR.call(JR.lget(f, :matches), :jm_consider, [JR.lget(f, :child)])
                            JR.lset(f, :attached, false)
                            JR.jforeach(JR.lget(f, :parents), fn jitem -> JR.lset(f, :parent, jitem) end, fn ->
                                if JR.call(JR.get(this, :state), :jm_attached, [JR.lget(f, :child), JR.lget(f, :parent)]) do
                                    JR.lset(f, :attached, true)
                                    throw(:jbreak)
                                end
                            end)
                            if (JR.lget(f, :attached) != JR.get(this, :inverted)) do
                                JR.call(JR.lget(f, :matches), :jm_include, [JR.lget(f, :child)])
                                JR.lset(f, :found, true)
                            end
                        end)
                        throw({:jreturn, JR.lget(f, :found)})
                    end
                    JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :child, jitem) end, fn ->
                        JR.jforeach(JR.lget(f, :parents), fn jitem -> JR.lset(f, :parent, jitem) end, fn ->
                            if JR.call(JR.get(this, :state), :jm_attached, [JR.lget(f, :child), JR.lget(f, :parent)]) do
                                throw({:jreturn, !JR.get(this, :inverted)})
                            end
                        end)
                    end)
                    throw({:jreturn, JR.get(this, :inverted)})
                )
            end
            if jstart <= 191 do
                if JR.get(this, :distanceTargets) do
                    throw({:jreturn, __MODULE__.jm_selectDistanceTargets(this)})
                end
                if (JR.get(this, :resultNode) >= 0) do
                    throw({:jreturn, __MODULE__.jm_objects(this, JR.lget(f, :name), p_index, p_picked)})
                end
                JR.call(this, :jm_collect, [JR.lget(f, :name), JR.get(this, :selection)])
                JR.lset(f, :destinationsForDistance, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.lget(f, :destinationsForDistance)])
                JR.lset(f, :distanceLimit, __MODULE__.jm_n(this, 2))
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :from, jitem) end, fn ->
                    if JR.call(JR.lget(f, :from), :jm_isDestroyed, []) do
                        throw(:jcontinue)
                    end
                    JR.jforeach(JR.lget(f, :destinationsForDistance), fn jitem -> JR.lset(f, :to, jitem) end, fn ->
                        if ((JR.lget(f, :from) == JR.lget(f, :to)) || JR.call(JR.lget(f, :to), :jm_isDestroyed, [])) do
                            throw(:jcontinue)
                        end
                        JR.lset(f, :dx, (JR.int32(JR.call(JR.get(JR.lget(f, :to), :gdObject), :jm_CenterX, []) - JR.call(JR.get(JR.lget(f, :from), :gdObject), :jm_CenterX, [])) * 1.0))
                        JR.lset(f, :dy, (JR.int32(JR.call(JR.get(JR.lget(f, :to), :gdObject), :jm_CenterY, []) - JR.call(JR.get(JR.lget(f, :from), :gdObject), :jm_CenterY, [])) * 1.0))
                        if (JR.get(this, :inverted) != ((:math.sqrt(((JR.lget(f, :dx) * JR.lget(f, :dx)) + (JR.lget(f, :dy) * JR.lget(f, :dy)))) < JR.lget(f, :distanceLimit)))) do
                            __MODULE__.jm_pick(this, p_picked, JR.lget(f, :from))
                            throw({:jreturn, true})
                        end
                    end)
                end)
                throw({:jreturn, false})
            end
            if jstart <= 192 do
                throw({:jreturn, (JR.get(this, :inverted) != GDLinkedGrid.jm_pathAction(this, JR.substring(JR.get(this, :type), JR.add(JR.call(JR.get(this, :type), :jm_lastIndexOf, ["::"]), 2))))})
            end
            if jstart <= 193 do
                throw({:jreturn, __MODULE__.jm_canReach(this, p_picked)})
            end
            if jstart <= 194 do
                throw({:jreturn, (JR.get(this, :inverted) != GDLinkedGrid.jm_reach(this, JR.get(this, :resultNode), (JR.get(this, :type) == "LinkTools::CanReachWithMaxWeight")))})
            end
            if jstart <= 195 do
                throw({:jreturn, GDLinkedGrid.jm_snap(this)})
            end
            if jstart <= 196 do
                throw({:jreturn, GDLinkedGrid.jm_linkIsometric(this)})
            end
            if jstart <= 197 do
                throw({:jreturn, __MODULE__.jm_calculateGridNeighbors(this)})
            end
            if jstart <= 198 do
                throw({:jreturn, __MODULE__.jm_linkHexagonalNeighbors(this, p_picked)})
            end
            if jstart <= 199 do
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                JR.lset(f, :sources, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :sources)])
                if (!JR.call(JR.lget(f, :sources), :jm_isEmpty, []) && (JR.alength(p_picked) > 0)) do
                    JR.lset(f, :source, JR.call(this, :jm_sourceLayer, [JR.lget(f, :sources)]))
                    JR.call(JR.lget(f, :sources), :jm_clear, [])
                    JR.call(JR.lget(f, :sources), :jm_add, [JR.lget(f, :source)])
                end
                JR.lset(f, :linked, JR.call(JR.get(this, :state), :jm_picks, [JR.get(this, :resultNode)]))
                JR.call(JR.lget(f, :linked), :jm_reset, [])
                JR.lset(f, :foundLink, false)
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
                    JR.call(JR.lget(f, :linked), :jm_consider, [JR.lget(f, :candidate)])
                    JR.jforeach(JR.lget(f, :sources), fn jitem -> JR.lset(f, :source, jitem) end, fn ->
                        if (JR.call(JR.get(JR.lget(f, :candidate), :linkedGDGameLayerList), :jm_contains, [JR.lget(f, :source)]) || JR.call(JR.get(JR.lget(f, :source), :linkedGDGameLayerList), :jm_contains, [JR.lget(f, :candidate)])) do
                            JR.call(JR.lget(f, :linked), :jm_include, [JR.lget(f, :candidate)])
                            if !JR.lget(f, :foundLink) do
                                __MODULE__.jm_pick(this, p_picked, JR.lget(f, :candidate))
                            end
                            JR.lset(f, :foundLink, true)
                            throw(:jbreak)
                        end
                    end)
                end)
                throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :foundLink))})
            end
            if jstart <= 200 do
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                JR.lset(f, :linkedPartners, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :linkedPartners)])
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :source, jitem) end, fn ->
                    JR.jforeach(JR.lget(f, :linkedPartners), fn jitem -> JR.lset(f, :partner, jitem) end, fn ->
                        JR.call(JR.get(JR.lget(f, :source), :linkedGDGameLayerList), :jm_remove, [JR.lget(f, :partner)])
                        JR.call(JR.get(JR.lget(f, :partner), :linkedGDGameLayerList), :jm_remove, [JR.lget(f, :source)])
                    end)
                end)
                throw({:jreturn, true})
            end
            if jstart <= 201 do
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                JR.jforeach(p_picked, fn jitem -> JR.lset(f, :selectedOwner, jitem) end, fn ->
                    if ((JR.lget(f, :selectedOwner) != nil) && JR.call(JR.get(this, :selection), :jm_contains, [JR.lget(f, :selectedOwner)])) do
                        JR.call(JR.get(this, :selection), :jm_clear, [])
                        JR.call(JR.get(this, :selection), :jm_add, [JR.lget(f, :selectedOwner)])
                        throw(:jbreak)
                    end
                end)
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :linkedOwner, jitem) end, fn ->
                    GDInstruction.jm_unlinkAll(JR.lget(f, :linkedOwner))
                end)
                throw({:jreturn, true})
            end
            if jstart <= 202 do
                throw({:jreturn, __MODULE__.jm_followRectangleBorder(this, p_picked)})
            end
            if jstart <= 203 do
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                if (JR.get(this, :createdOrbitTarget) && (JR.call(JR.get(this, :selection), :jm_size, []) > 1)) do
                    JR.call(JR.call(JR.get(this, :selection), :jm_subList, [0, JR.int32(JR.call(JR.get(this, :selection), :jm_size, []) - 1)]), :jm_clear, [])
                end
                JR.lset(f, :partners, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :partners)])
                if ((JR.alength(JR.get(this, :instanceFilters)) > 0) && (JR.alength(p_picked) == 1)) do
                    GDInstruction.jm_restrictLinkSource(JR.get(this, :selection), JR.aget(p_picked, 0))
                    GDInstruction.jm_restrictLinkSource(JR.lget(f, :partners), JR.aget(p_picked, 0))
                end
                if ((JR.get(this, :nearestNode) >= 0) && JR.call(JR.get(JR.get(this, :state), :nearestByNode), :jm_containsKey, [JR.get(this, :nearestNode)])) do
                    JR.lset(f, :nearest, JR.call(JR.get(JR.get(this, :state), :nearestByNode), :jm_get, [JR.get(this, :nearestNode)]))
                    if JR.call(JR.get(this, :selection), :jm_contains, [JR.lget(f, :nearest)]) do
                        JR.call(JR.get(this, :selection), :jm_clear, [])
                        JR.call(JR.get(this, :selection), :jm_add, [JR.lget(f, :nearest)])
                    end
                    if JR.call(JR.lget(f, :partners), :jm_contains, [JR.lget(f, :nearest)]) do
                        JR.call(JR.lget(f, :partners), :jm_clear, [])
                        JR.call(JR.lget(f, :partners), :jm_add, [JR.lget(f, :nearest)])
                    end
                end
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :first, jitem) end, fn ->
                    JR.jforeach(JR.lget(f, :partners), fn jitem -> JR.lset(f, :second, jitem) end, fn ->
                        GDInstruction.jm_link(JR.lget(f, :first), JR.lget(f, :second))
                    end)
                end)
                throw({:jreturn, true})
            end
            if jstart <= 204 do
                throw({:jreturn, __MODULE__.jm_objects(this, __MODULE__.jm_p(this, 1), p_index, p_picked)})
            end
            if jstart <= 205 do
                throw({:jreturn, __MODULE__.jm_objects(this, (if (__MODULE__.jm_p(this, 1) == ""), do: JR.lget(f, :name), else: __MODULE__.jm_p(this, 1)), p_index, p_picked)})
            end
            if jstart <= 206 do
                throw({:jreturn, __MODULE__.jm_objects(this, __MODULE__.jm_p(this, 3), p_index, p_picked)})
            end
            if jstart <= 207 do
                throw({:jreturn, __MODULE__.jm_objects(this, __MODULE__.jm_p(this, 1), p_index, p_picked)})
            end
            if jstart <= 208 do
                JR.call(this, :jm_collect, [(if (__MODULE__.jm_p(this, 1) == ""), do: JR.lget(f, :name), else: __MODULE__.jm_p(this, 1)), JR.get(this, :selection)])
                throw({:jreturn, !JR.get(this, :inverted)})
            end
            if jstart <= 209 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_castViewRay(this, p_picked))})
            end
            if jstart <= 210 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(this, :jm_countInstances, [__MODULE__.jm_p(this, 1), false]), 2))})
            end
            if jstart <= 211 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, __MODULE__.jm_n(this, 0), 1))})
            end
            if jstart <= 212 do
                (
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                    if JR.call(JR.get(this, :selection), :jm_isEmpty, []) do
                        throw({:jreturn, false})
                    end
                    JR.lset(f, :sprites, J.ArrayList.jnew())
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :sprites)])
                    if JR.call(JR.lget(f, :sprites), :jm_isEmpty, []) do
                        throw({:jreturn, false})
                    end
                    JR.lset(f, :target, (if JR.get(this, :createdOrbitTarget), do: JR.call(JR.lget(f, :sprites), :jm_get, [JR.int32(JR.call(JR.lget(f, :sprites), :jm_size, []) - 1)]), else: JR.call(this, :jm_sourceLayer, [JR.lget(f, :sprites)])))
                    throw({:jreturn, JR.call(JR.get(this, :state), :jm_renderStroke, [JR.call(this, :jm_sourceLayer, [JR.get(this, :selection)]), JR.lget(f, :target)])})
                )
            end
            if jstart <= 213 do
                (
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                    if JR.call(JR.get(this, :selection), :jm_isEmpty, []) do
                        throw({:jreturn, true})
                    end
                    JR.lset(f, :target, __MODULE__.jm_pickedViewLayer(this))
                    if (JR.get(JR.lget(f, :target), :renderView) == GDRenderView.jstatic_EMPTY()) do
                        JR.rput(JR.lget(f, :target), :renderView, GDRenderView.jnew())
                    end
                    JR.call(JR.get(JR.lget(f, :target), :renderView), :jm_capture, [JR.get(JR.get(this, :state), :layerManager), JR.call(JR.get(this, :state), :jm_cameraLeft, [""]), JR.call(JR.get(this, :state), :jm_cameraTop, [""]), JR.call(JR.get(this, :util), :jm_SceneWindowWidth, []), JR.call(JR.get(this, :util), :jm_SceneWindowHeight, []), __MODULE__.jm_p(this, 2)])
                    throw({:jreturn, true})
                )
            end
            if jstart <= 214 do
                (
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                    if JR.call(JR.get(this, :selection), :jm_isEmpty, []) do
                        throw({:jreturn, true})
                    end
                    JR.lset(f, :focus, JR.get(__MODULE__.jm_pickedViewLayer(this), :gdObject))
                    JR.lset(f, :camera, __MODULE__.jm_s(this, 6))
                    JR.lset(f, :width, JR.call(JR.get(this, :util), :jm_SceneWindowWidth, []))
                    JR.lset(f, :height, JR.call(JR.get(this, :util), :jm_SceneWindowHeight, []))
                    JR.lset(f, :left, max(JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))), min(JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 4))) - JR.lget(f, :width)), JR.int32(JR.call(JR.lget(f, :focus), :jm_X, []) + div((JR.int32(JR.get(JR.lget(f, :focus), :width) - JR.lget(f, :width))), 2)))))
                    JR.lset(f, :top, max(JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))), min(JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 5))) - JR.lget(f, :height)), JR.int32(JR.call(JR.lget(f, :focus), :jm_Y, []) + div((JR.int32(JR.get(JR.lget(f, :focus), :height) - JR.lget(f, :height))), 2)))))
                    JR.call(JR.get(this, :state), :jm_centerWorldView, [JR.lget(f, :camera), JR.lget(f, :left), JR.lget(f, :top)])
                    throw({:jreturn, true})
                )
            end
            if jstart <= 215 do
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
                if !JR.call(JR.get(this, :selection), :jm_isEmpty, []) do
                    JR.lset(f, :focus, JR.get(JR.call(JR.get(this, :selection), :jm_get, [0]), :gdObject))
                    JR.lset(f, :camera, __MODULE__.jm_s(this, 3))
                    JR.lset(f, :left, JR.int32(JR.int32(JR.call(JR.lget(f, :focus), :jm_X, []) + div(JR.get(JR.lget(f, :focus), :width), 2)) - div(JR.call(JR.get(this, :util), :jm_SceneWindowWidth, []), 2)))
                    JR.lset(f, :top, JR.int32(JR.int32(JR.call(JR.lget(f, :focus), :jm_Y, []) + div(JR.get(JR.lget(f, :focus), :height), 2)) - div(JR.call(JR.get(this, :util), :jm_SceneWindowHeight, []), 2)))
                    if JR.get(this, :roomView) do
                        JR.call(JR.get(this, :state), :jm_centerWorldView, [JR.lget(f, :camera), JR.lget(f, :left), JR.lget(f, :top)])
                        throw({:jreturn, true})
                    end
                    JR.lset(f, :physicsTarget, (JR.call(JR.get(this, :state), :jm_hasPhysics, []) && JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_hasAnchor, [JR.call(JR.get(this, :selection), :jm_get, [0]), "Center"])))
                    if (JR.lget(f, :physicsTarget) && ((JR.call("yes", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 2)]) || JR.call("true", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 2)])))) do
                        JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_followCamera, [JR.lget(f, :camera), JR.call(JR.get(this, :selection), :jm_get, [0])])
                    end
                    if (((JR.call(JR.get(this, :state), :jm_usesGroupCamera, [JR.lget(f, :camera)]) || JR.call(JR.get(JR.get(this, :state), :platforms), :jm_hasBodies, [])) || JR.call(JR.get(JR.get(this, :state), :topDown), :jm_usesGrid, [JR.call(JR.get(this, :selection), :jm_get, [0])])) || JR.call(JR.get(this, :state), :jm_hasPhysics, [])) do
                        JR.call(JR.get(this, :state), :jm_centerWorldView, [JR.lget(f, :camera), JR.lget(f, :left), JR.lget(f, :top)])
                    else
                        __MODULE__.jm_setCameraOrigin(this, JR.lget(f, :camera), ((JR.call(JR.get(this, :state), :jm_cameraLeft, [JR.lget(f, :camera)]) * 1.0) + JR.lget(f, :left)), JR.int32(JR.call(JR.get(this, :state), :jm_cameraTop, [JR.lget(f, :camera)]) + JR.lget(f, :top)))
                    end
                end
                throw({:jreturn, true})
            end
            if jstart <= 216 do
                throw({:jreturn, (JR.get(this, :inverted) != JR.get(JR.get(this, :state), :resumed))})
            end
            if jstart <= 217 do
                JR.lset(f, :sign, (if ("-" == __MODULE__.jm_p(this, 1)), do: -1, else: 1))
                if ("=" == __MODULE__.jm_p(this, 1)) do
                    JR.put(JR.get(this, :state), :cameraPitch, 0.0)
                    JR.put(JR.get(this, :state), :cameraYaw, 0.0)
                end
                if !(__MODULE__.jm_p(this, 2) == "") do
                    JR.put(JR.get(this, :state), :cameraPitch, (JR.get(JR.get(this, :state), :cameraPitch) + ((JR.lget(f, :sign) * 1.0) * __MODULE__.jm_n(this, 2))))
                end
                if !(__MODULE__.jm_p(this, 3) == "") do
                    JR.put(JR.get(this, :state), :cameraYaw, (JR.get(JR.get(this, :state), :cameraYaw) + ((JR.lget(f, :sign) * 1.0) * __MODULE__.jm_n(this, 3))))
                end
                throw({:jreturn, true})
            end
            if jstart <= 218 do
                JR.lset(f, :scale, __MODULE__.jm_n(this, 1))
                if ((JR.lget(f, :scale) >= 0.0) && J.Double.jm_isFinite(JR.lget(f, :scale))) do
                    JR.rput(JR.get(this, :state), :timeScale, JR.lget(f, :scale))
                end
                throw({:jreturn, true})
            end
            if jstart <= 219 do
                JR.lset(f, :layerScale, __MODULE__.jm_n(this, 2))
                if ((JR.lget(f, :layerScale) >= 0.0) && J.Double.jm_isFinite(JR.lget(f, :layerScale))) do
                    JR.call(JR.get(JR.get(this, :state), :layerTimeScale), :jm_put, [__MODULE__.jm_s(this, 1), JR.lget(f, :layerScale)])
                end
                throw({:jreturn, true})
            end
            if jstart <= 220 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.get(JR.get(this, :state), :timeScale), 1))})
            end
            if jstart <= 221 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, ((JR.call(JR.get(this, :state), :jm_cameraLeft, [__MODULE__.jm_s(this, 3)]) * 1.0) + ((JR.call(JR.get(this, :util), :jm_SceneWindowWidth, []) * 1.0) / 2.0)), 1))})
            end
            if jstart <= 222 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, ((JR.call(JR.get(this, :state), :jm_cameraTop, [__MODULE__.jm_s(this, 3)]) * 1.0) + ((JR.call(JR.get(this, :util), :jm_SceneWindowHeight, []) * 1.0) / 2.0)), 1))})
            end
            if jstart <= 223 do
                throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(JR.get(JR.get(this, :state), :layerTimeScale), :jm_getOrDefault, [__MODULE__.jm_s(this, 1), 1.0]), 2))})
            end
            if jstart <= 224 do
                throw({:jreturn, __MODULE__.jm_objects(this, JR.lget(f, :name), p_index, p_picked)})
            end
        end)
    end)
  end

  def jm_execute(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_execute, [this, a1, a2])


  def jm_withNumberFilter(this, p_name, p_operator, p_value, p_inverted) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_operator) or is_nil(p_operator)) and (is_binary(p_value) or is_nil(p_value)) and is_boolean(p_inverted) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :numberFilters), :jm_add, [JR.afrom([p_name, p_operator, p_value, JR.str(p_inverted)])])
        throw({:jreturn, this})
    end)
  end

  def jm_withNumberFilter(this, a1, a2, a3, a4), do: JR.scall(GDInstructionOperands, :jm_withNumberFilter, [this, a1, a2, a3, a4])


  def jm_matchesNumbers(this, p_anyType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :numberFilters), fn jitem -> JR.lset(f, :filter, jitem) end, fn ->
            l_value = JR.call(this, :jm_numericVariable, [p_anyType, JR.aget(JR.lget(f, :filter), 0)])
            if ((JR.aget(JR.lget(f, :filter), 3) == "true") == GDInstructionOperands.jm_compare(l_value, JR.aget(JR.lget(f, :filter), 1), JR.call(this, :jm_number, [JR.aget(JR.lget(f, :filter), 2)]))) do
                throw({:jreturn, false})
            end
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_withStringFilter(this, p_name, p_operator, p_text, p_inverted) when (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_operator) or is_nil(p_operator)) and (is_binary(p_text) or is_nil(p_text)) and is_boolean(p_inverted) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :stringFilters), :jm_add, [JR.afrom([p_name, p_operator, p_text, JR.str(p_inverted)])])
        throw({:jreturn, this})
    end)
  end

  def jm_withStringFilter(this, a1, a2, a3, a4), do: JR.scall(GDInstructionOperands, :jm_withStringFilter, [this, a1, a2, a3, a4])


  def jm_withCaptionFilter(this, p_operator, p_text, p_inverted) when (is_binary(p_operator) or is_nil(p_operator)) and (is_binary(p_text) or is_nil(p_text)) and is_boolean(p_inverted) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :captionFilters), :jm_add, [JR.afrom([p_operator, p_text, JR.str(p_inverted)])])
        throw({:jreturn, this})
    end)
  end

  def jm_withCaptionFilter(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_withCaptionFilter, [this, a1, a2, a3])


  def jm_matchesCaptions(this, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :captionFilters), fn jitem -> JR.lset(f, :filter, jitem) end, fn ->
            l_comparison = JR.call(JR.call(p_layer, :jm_Text, []), :jm_compareTo, [JR.call(this, :jm_text, [JR.aget(JR.lget(f, :filter), 1)])])
            if ((JR.aget(JR.lget(f, :filter), 2) == "true") == GDInstructionOperands.jm_compare(l_comparison, JR.aget(JR.lget(f, :filter), 0), 0)) do
                throw({:jreturn, false})
            end
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_matchesStrings(this, p_anyType) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :stringFilters), fn jitem -> JR.lset(f, :filter, jitem) end, fn ->
            l_stored = (if JR.call(JR.get(this, :variables), :jm_has, [p_anyType, JR.aget(JR.lget(f, :filter), 0)]), do: JR.call(JR.call(JR.get(this, :variables), :jm_get, [p_anyType, JR.aget(JR.lget(f, :filter), 0)]), :jm_toString, []), else: "")
            if ((JR.aget(JR.lget(f, :filter), 3) == "true") == GDInstructionOperands.jm_compare(JR.call(l_stored, :jm_compareTo, [JR.call(this, :jm_text, [JR.aget(JR.lget(f, :filter), 2)])]), JR.aget(JR.lget(f, :filter), 1), 0)) do
                throw({:jreturn, false})
            end
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_withAccumulatedForce(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :accumulatedForce, true)
        throw({:jreturn, this})
    end)
  end


  def jm_withBehaviorAction(this, p_node, p_defaults) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :behaviorAction, true)
        JR.call(JR.get(this, :behaviorExpressions), :jm_put, [JR.get(this, :type), p_node])
        JR.rput(this, :behaviorDefaults, p_defaults)
        throw({:jreturn, this})
    end)
  end


  def jm_withHealthDefaults(this, p_initial, p_maximum) when (is_binary(p_initial) or is_nil(p_initial)) and (is_binary(p_maximum) or is_nil(p_maximum)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :healthDefaults, JR.afrom([JR.afrom(["Health", "Number", p_initial]), JR.afrom(["CurrentHealth", "Number", p_initial]), JR.afrom(["MaxHealth", "Number", p_maximum])]))
        throw({:jreturn, this})
    end)
  end

  def jm_withHealthDefaults(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withHealthDefaults, [this, a1, a2])


  def jm_withSwipe(this, p_seconds, p_distance) when is_number(p_seconds) and is_number(p_distance) do
    p_seconds = p_seconds * 1.0
    p_distance = p_distance * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :swipeSeconds, p_seconds)
        JR.put(this, :swipeDistance, p_distance)
        throw({:jreturn, this})
    end)
  end

  def jm_withSwipe(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withSwipe, [this, a1, a2])


  def jm_withBehaviorExpression(this, p_function, p_node) when (is_binary(p_function) or is_nil(p_function)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :behaviorExpressions), :jm_put, [p_function, p_node])
        throw({:jreturn, this})
    end)
  end

  def jm_withBehaviorExpression(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withBehaviorExpression, [this, a1, a2])


  def jm_behaviorValue(this, p_layer, p_function, p_argument) when (is_binary(p_function) or is_nil(p_function)) and (is_binary(p_argument) or is_nil(p_argument)) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_name = JR.call(p_function, :jm_replace, ["::this.gdUtil.", "::"])
        if String.ends_with?(l_name, "::JoystickAngle") do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_joystick, [p_layer, true])})
        end
        if String.ends_with?(l_name, "::JoystickForce") do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_joystick, [p_layer, false])})
        end
        if String.ends_with?(l_name, ".ObjectStack::Height") do
            throw({:jreturn, (JR.call(JR.call(JR.get(this, :state), :jm_stack, [p_layer]), :jm_size, []) * 1.0)})
        end
        if String.ends_with?(l_name, ".ObjectStack::HeightOf") do
            l_elements = J.ArrayList.jnew()
            JR.call(this, :jm_collect, [String.trim(p_argument), l_elements])
            if JR.call(l_elements, :jm_isEmpty, []) do
                throw({:jreturn, (-1 * 1.0)})
            end
            l_stack = JR.call(JR.get(this, :state), :jm_stack, [p_layer])
            if ((JR.get(this, :selected) < JR.call(JR.get(this, :selection), :jm_size, [])) && JR.call(l_elements, :jm_contains, [JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)])])) do
                throw({:jreturn, JR.call(l_stack, :jm_indexOf, [JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)])])})
            end
            throw({:jreturn, JR.call(l_stack, :jm_indexOf, [JR.call(this, :jm_sourceLayer, [l_elements])])})
        end
        if String.ends_with?(l_name, ".ObjectSpawner::SpawnerCapacity") do
            throw({:jreturn, (JR.get(JR.call(JR.get(this, :state), :jm_spawner, [p_layer]), :capacity) * 1.0)})
        end
        if String.ends_with?(l_name, ".ObjectSpawner::SpawnPeriod") do
            throw({:jreturn, JR.get(JR.call(JR.get(this, :state), :jm_spawner, [p_layer]), :period)})
        end
        if (String.ends_with?(l_name, "::AimingAngle") || JR.call(l_name, :jm_contains, [".PlayingCard::"])) do
            throw({:jreturn, JR.scall(GDInstructionOperands, :jm_behaviorValue, [this, p_layer, p_function, p_argument])})
        end
        l_expression = JR.call(JR.get(this, :behaviorExpressions), :jm_get, [l_name])
        if (l_expression == nil) do
            throw({:jreturn, JR.scall(GDInstructionOperands, :jm_behaviorValue, [this, p_layer, p_function, p_argument])})
        end
        l_behavior = JR.substring(l_name, JR.add(JR.index_of(l_name, ?.), 1), JR.index_of(l_name, "::"))
        l_arguments = (if (p_argument == ""), do: JR.afrom(["", p_layer, l_behavior]), else: JR.afrom(["", p_layer, l_behavior, JR.call(this, :jm_number, [p_argument])]))
        JR.call(l_expression, :jm_processExtensionParams, [l_arguments, JR.anew(JR.alength(l_arguments), 0, "I"), JR.anew(JR.alength(l_arguments), 0, "J"), JR.anew(JR.alength(l_arguments), 0.0, "F")])
        throw({:jreturn, JR.call((JR.call(l_expression, :jm_getReturnValue, [])), :jm_doubleValue, [])})
    end)
  end

  def jm_behaviorValue(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_behaviorValue, [this, a1, a2, a3])


  def jm_withButtonFilter(this, p_type, p_inverted) when (is_binary(p_type) or is_nil(p_type)) and is_boolean(p_inverted) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :buttonFilter, p_type)
        JR.put(this, :buttonInverted, p_inverted)
        throw({:jreturn, this})
    end)
  end

  def jm_withButtonFilter(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withButtonFilter, [this, a1, a2])


  def jm_buttonMatches(this, p_layer, p_type) when (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if !JR.call(JR.get(this, :state), :jm_layerVisible, [JR.get(JR.get(p_layer, :gdObject), :gdLayerName)]) do
            throw({:jreturn, false})
        end
        if String.ends_with?(p_type, "::IsClicked") do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_clicked, [p_layer])})
        end
        if String.ends_with?(p_type, "::IsPressed") do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_pressing, [p_layer])})
        end
        if String.ends_with?(p_type, "::IsPressedOutside") do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_pressedOutside, [p_layer])})
        end
        l_over = JR.call(JR.get(this, :state), :jm_hovered, [p_layer, JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])])
        if String.ends_with?(p_type, "::IsHovered") do
            throw({:jreturn, (l_over && !JR.call(JR.get(this, :state), :jm_pressing, [p_layer]))})
        end
        throw({:jreturn, ((!l_over && !JR.call(JR.get(this, :state), :jm_pressing, [p_layer])) && !JR.call(JR.get(this, :state), :jm_pressedOutside, [p_layer]))})
    end)
  end

  def jm_buttonMatches(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_buttonMatches, [this, a1, a2])


  def jm_withPointerSelection(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pointerSelection, p_name)
        throw({:jreturn, this})
    end)
  end

  def jm_withPointerSelection(this, a1), do: JR.scall(GDInstructionOperands, :jm_withPointerSelection, [this, a1])


  def jm_withCollisionOrigin(this, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :originX, p_x)
        JR.put(this, :originY, p_y)
        throw({:jreturn, this})
    end)
  end

  def jm_withCollisionOrigin(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withCollisionOrigin, [this, a1, a2])


  def jm_withPointerSource(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :pointerSource, true)
        throw({:jreturn, this})
    end)
  end


  def jm_withPointerFilter(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :pointerFilter, true)
        throw({:jreturn, this})
    end)
  end


  def jm_withCreatedMarchingField(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :fieldCellWidth, p_width)
        JR.put(this, :fieldCellHeight, p_height)
        throw({:jreturn, __MODULE__.jm_withNewestInstance(this)})
    end)
  end

  def jm_withCreatedMarchingField(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withCreatedMarchingField, [this, a1, a2])


  def jm_withNewestStackMember(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :newestStackMember, true)
        throw({:jreturn, this})
    end)
  end


  def jm_withCreatedOrbitTarget(this) do
    _ = this
    __MODULE__.jm_withNewestInstance(this)
  end


  def jm_withNewestInstance(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :createdOrbitTarget, true)
        throw({:jreturn, this})
    end)
  end


  def jm_withPlatformCollisionSelection(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :platformCollisionSelection, true)
        throw({:jreturn, this})
    end)
  end


  def jm_withIteratedCollisionTarget(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :iteratedCollisionTarget, true)
        throw({:jreturn, this})
    end)
  end


  def jm_withCollisionSlot(this, p_slot) when is_integer(p_slot) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :collisionSlot, p_slot)
        throw({:jreturn, this})
    end)
  end

  def jm_withCollisionSlot(this, a1), do: JR.scall(GDInstructionOperands, :jm_withCollisionSlot, [this, a1])


  def jm_tileOverlap(p_map, p_left, p_top, p_right, p_bottom) when is_number(p_left) and is_number(p_top) and is_number(p_right) and is_number(p_bottom) do
    p_left = p_left * 1.0
    p_top = p_top * 1.0
    p_right = p_right * 1.0
    p_bottom = p_bottom * 1.0
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_surfaces = JR.get(p_map, :tileSurfaces)
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(l_surfaces)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 4)) end, fn ->
            if ((((p_right > JR.add(JR.call(p_map, :jm_getXP, []), JR.aget(l_surfaces, JR.lget(f, :i)))) && (p_bottom > JR.add(JR.call(p_map, :jm_getYP, []), JR.aget(l_surfaces, JR.int32(JR.lget(f, :i) + 1))))) && (p_left < JR.add(JR.call(p_map, :jm_getXP, []), JR.aget(l_surfaces, JR.int32(JR.lget(f, :i) + 2))))) && (p_top < JR.add(JR.call(p_map, :jm_getYP, []), JR.aget(l_surfaces, JR.int32(JR.lget(f, :i) + 3))))) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end

  def jm_tileOverlap(a1, a2, a3, a4, a5), do: JR.scall(GDInstructionOperands, :jm_tileOverlap, [a1, a2, a3, a4, a5])


  def jm_intersectsTiles(p_map, p_other) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_surfaces = JR.get(p_other, :tileSurfaces)
        if (l_surfaces == GDGameLayer.jstatic_NO_TILE_SURFACES()) do
            throw({:jreturn, GDInstruction.jm_tileOverlap(p_map, GDInstructionOperands.jm_property(JR.get(p_other, :gdObject), "BoundingBoxLeft"), GDInstructionOperands.jm_property(JR.get(p_other, :gdObject), "BoundingBoxTop"), GDInstructionOperands.jm_property(JR.get(p_other, :gdObject), "BoundingBoxRight"), GDInstructionOperands.jm_property(JR.get(p_other, :gdObject), "BoundingBoxBottom"))})
        end
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(l_surfaces)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 4)) end, fn ->
            if GDInstruction.jm_tileOverlap(p_map, JR.add(JR.call(p_other, :jm_getXP, []), JR.aget(l_surfaces, JR.lget(f, :i))), JR.add(JR.call(p_other, :jm_getYP, []), JR.aget(l_surfaces, JR.int32(JR.lget(f, :i) + 1))), JR.add(JR.call(p_other, :jm_getXP, []), JR.aget(l_surfaces, JR.int32(JR.lget(f, :i) + 2))), JR.add(JR.call(p_other, :jm_getYP, []), JR.aget(l_surfaces, JR.int32(JR.lget(f, :i) + 3)))) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_orbitContact(p_surface, p_moving, p_contact) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_angle = ((JR.call(p_surface, :jm_Angle, [])) * (:math.pi() / 180.0))
        l_cos = :math.cos(l_angle)
        l_sin = :math.sin(l_angle)
        l_dx = (JR.int32(JR.call(p_moving, :jm_CenterX, []) - JR.call(p_surface, :jm_CenterX, [])) * 1.0)
        l_dy = (JR.int32(JR.call(p_moving, :jm_CenterY, []) - JR.call(p_surface, :jm_CenterY, [])) * 1.0)
        l_c = abs(l_cos)
        l_s = abs(l_sin)
        if (((2 * abs(l_dx)) > (((JR.get(p_moving, :width) * 1.0) + (l_c * (JR.get(p_surface, :width) * 1.0))) + (l_s * (JR.get(p_surface, :height) * 1.0)))) || ((2 * abs(l_dy)) > (((JR.get(p_moving, :height) * 1.0) + (l_s * (JR.get(p_surface, :width) * 1.0))) + (l_c * (JR.get(p_surface, :height) * 1.0))))) do
            throw({:jreturn, false})
        end
        l_u = ((l_dx * l_cos) + (l_dy * l_sin))
        l_v = ((l_dy * l_cos) - (l_dx * l_sin))
        l_along = ((((((JR.get(p_surface, :width) * 1.0) + (l_c * (JR.get(p_moving, :width) * 1.0))) + (l_s * (JR.get(p_moving, :height) * 1.0)))) * 0.5) - abs(l_u))
        l_across = ((((((JR.get(p_surface, :height) * 1.0) + (l_s * (JR.get(p_moving, :width) * 1.0))) + (l_c * (JR.get(p_moving, :height) * 1.0)))) * 0.5) - abs(l_v))
        if ((l_along < 0.0) || (l_across < 0.0)) do
            throw({:jreturn, false})
        end
        if (JR.alength(p_contact) == 3) do
            l_sign = JR.copy_sign(1.0, (if (l_along < l_across), do: l_u, else: l_v))
            JR.aset(p_contact, 0, (l_sign * ((if (l_along < l_across), do: l_cos, else: -l_sin))))
            JR.aset(p_contact, 1, (l_sign * ((if (l_along < l_across), do: l_sin, else: l_cos))))
            JR.aset(p_contact, 2, JR.add(min(l_along, l_across), 1))
        end
        throw({:jreturn, true})
    end)
  end


  def jm_fieldContact(p_field, p_body, p_displacement) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_left = GDInstructionOperands.jm_edgeCoordinate(p_body, "BoundingBoxLeft")
        l_right = GDInstructionOperands.jm_edgeCoordinate(p_body, "BoundingBoxRight")
        l_top = GDInstructionOperands.jm_edgeCoordinate(p_body, "BoundingBoxTop")
        l_bottom = GDInstructionOperands.jm_edgeCoordinate(p_body, "BoundingBoxBottom")
        JR.lset(f, :west, 0.0)
        JR.lset(f, :east, 0.0)
        JR.lset(f, :north, 0.0)
        JR.lset(f, :south, 0.0)
        l_bounds = JR.call(p_field, :jm_hitboxes, [])
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(l_bounds)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 4)) end, fn ->
            l_x = JR.aget(l_bounds, JR.lget(f, :i))
            l_y = JR.aget(l_bounds, JR.int32(JR.lget(f, :i) + 1))
            l_endX = JR.int32(l_x + JR.aget(l_bounds, JR.int32(JR.lget(f, :i) + 2)))
            l_endY = JR.int32(l_y + JR.aget(l_bounds, JR.int32(JR.lget(f, :i) + 3)))
            if ((((l_right <= (l_x * 1.0)) || (l_left >= (l_endX * 1.0))) || (l_top >= (l_endY * 1.0))) || (l_bottom <= (l_y * 1.0))) do
                throw(:jcontinue)
            end
            if (JR.alength(p_displacement) == 0) do
                throw({:jreturn, true})
            end
            JR.lset(f, :west, max(JR.lget(f, :west), (l_right - (l_x * 1.0))))
            JR.lset(f, :east, max(JR.lget(f, :east), ((l_endX * 1.0) - l_left)))
            JR.lset(f, :north, max(JR.lget(f, :north), (l_bottom - (l_y * 1.0))))
            JR.lset(f, :south, max(JR.lget(f, :south), ((l_endY * 1.0) - l_top)))
        end)
        if (JR.lget(f, :west) == 0.0) do
            throw({:jreturn, false})
        end
        l_dx = (if (JR.lget(f, :west) < JR.lget(f, :east)), do: -:math.ceil(JR.lget(f, :west)), else: :math.ceil(JR.lget(f, :east)))
        l_dy = (if (JR.lget(f, :north) < JR.lget(f, :south)), do: -:math.ceil(JR.lget(f, :north)), else: :math.ceil(JR.lget(f, :south)))
        JR.aset(p_displacement, 0, (if (abs(l_dx) < abs(l_dy)), do: l_dx, else: (0 * 1.0)))
        JR.aset(p_displacement, 1, (if (abs(l_dx) < abs(l_dy)), do: (0 * 1.0), else: l_dy))
        throw({:jreturn, true})
    end)
  end


  def jm_intersects(p_first, p_second) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (((p_first == p_second) || JR.call(p_first, :jm_isDestroyed, [])) || JR.call(p_second, :jm_isDestroyed, [])) do
            throw({:jreturn, false})
        end
        if (JR.get(p_first, :field) != GDMarchingField.jstatic_EMPTY()) do
            throw({:jreturn, GDInstruction.jm_fieldContact(JR.get(p_first, :field), p_second, GDInstruction.jstatic_NO_CONTACT())})
        end
        if (JR.get(p_second, :field) != GDMarchingField.jstatic_EMPTY()) do
            throw({:jreturn, GDInstruction.jm_fieldContact(JR.get(p_second, :field), p_first, GDInstruction.jstatic_NO_CONTACT())})
        end
        if (JR.call(p_first, :jm_hasPathBox, []) && JR.call(p_second, :jm_hasPathBox, [])) do
            throw({:jreturn, JR.call(p_first, :jm_pathContact, [p_second])})
        end
        l_a = JR.get(p_first, :gdObject)
        l_b = JR.get(p_second, :gdObject)
        if (JR.get(l_b, :orbitSurface) && (JR.int32(JR.call(l_a, :jm_Angle, [])) == 0)) do
            throw({:jreturn, GDInstruction.jm_orbitContact(l_b, l_a, GDInstruction.jstatic_NO_CONTACT())})
        end
        if (JR.get(l_a, :orbitSurface) && (JR.int32(JR.call(l_b, :jm_Angle, [])) == 0)) do
            throw({:jreturn, GDInstruction.jm_orbitContact(l_a, l_b, GDInstruction.jstatic_NO_CONTACT())})
        end
        if ((((((JR.int32(JR.call(l_a, :jm_Angle, [])) == 0) && (JR.int32(JR.call(l_b, :jm_Angle, [])) == 0)) && (JR.get(l_a, :width) > 0)) && (JR.get(l_a, :height) > 0)) && (JR.get(l_b, :width) > 0)) && (JR.get(l_b, :height) > 0)) do
            if ((JR.alength(JR.call(l_a, :jm_collisionParts, [])) > 0) && (JR.alength(JR.call(l_b, :jm_collisionParts, [])) == 0)) do
                throw({:jreturn, JR.call(l_a, :jm_intersectsCenteredParts, [l_b])})
            end
            if ((JR.alength(JR.call(l_b, :jm_collisionParts, [])) > 0) && (JR.alength(JR.call(l_a, :jm_collisionParts, [])) == 0)) do
                throw({:jreturn, JR.call(l_b, :jm_intersectsCenteredParts, [l_a])})
            end
        end
        if (((((JR.get(l_a, :width) > 0) && (JR.get(l_b, :width) > 0)) && (JR.get(l_a, :height) > 0)) && (JR.get(l_b, :height) > 0)) && (((((GDInstructionOperands.jm_property(l_a, "BoundingBoxRight") < GDInstructionOperands.jm_property(l_b, "BoundingBoxLeft")) || (GDInstructionOperands.jm_property(l_b, "BoundingBoxRight") < GDInstructionOperands.jm_property(l_a, "BoundingBoxLeft"))) || (GDInstructionOperands.jm_property(l_a, "BoundingBoxBottom") < GDInstructionOperands.jm_property(l_b, "BoundingBoxTop"))) || (GDInstructionOperands.jm_property(l_b, "BoundingBoxBottom") < GDInstructionOperands.jm_property(l_a, "BoundingBoxTop"))))) do
            throw({:jreturn, false})
        end
        if (JR.get(p_first, :tileSurfaces) != GDGameLayer.jstatic_NO_TILE_SURFACES()) do
            throw({:jreturn, GDInstruction.jm_intersectsTiles(p_first, p_second)})
        end
        if (JR.get(p_second, :tileSurfaces) != GDGameLayer.jstatic_NO_TILE_SURFACES()) do
            throw({:jreturn, GDInstruction.jm_intersectsTiles(p_second, p_first)})
        end
        if ((((JR.get(l_b, :width) == 0) && (JR.get(l_b, :height) == 0)) && (JR.get(l_a, :width) > 0)) && (JR.get(l_a, :height) > 0)) do
            throw({:jreturn, JR.call(JR.call(p_second, :jm_getCollidableInferface, []), :jm_isCollision, [p_second, p_first])})
        end
        throw({:jreturn, JR.call(JR.call(p_first, :jm_getCollidableInferface, []), :jm_isCollision, [p_first, p_second])})
    end)
  end


  def jm_restrictLinkSource(p_layers, p_source) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if JR.call(p_layers, :jm_contains, [p_source]) do
            JR.call(p_layers, :jm_clear, [])
            JR.call(p_layers, :jm_add, [p_source])
        end
    end)
  end


  def jm_followRectangleBorder(this, p_picked) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
        if (JR.alength(p_picked) == 1) do
            GDInstruction.jm_restrictLinkSource(JR.get(this, :selection), JR.aget(p_picked, 0))
        end
        l_centers = J.ArrayList.jnew()
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 3), l_centers])
        l_chooseCorner = (JR.get(this, :type) == "RectangleMovement::MoveToNearestCorner")
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :moving, jitem) end, fn ->
            if (JR.call(JR.lget(f, :moving), :jm_isDestroyed, []) || (JR.get(JR.lget(f, :moving), :rectanglePath) == GDRectanglePath.jstatic_EMPTY())) do
                throw(:jcontinue)
            end
            JR.lset(f, :selectedCenter, -1)
            JR.lset(f, :distance, J.Double.jstatic_POSITIVE_INFINITY())
            JR.lset(f, :i, 0)
            JR.jfor(fn -> (JR.lget(f, :i) < JR.call(l_centers, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                JR.lset(f, :center, JR.call(l_centers, :jm_get, [JR.lget(f, :i)]))
                if ((JR.lget(f, :moving) == JR.lget(f, :center)) || JR.call(JR.lget(f, :center), :jm_isDestroyed, [])) do
                    throw(:jcontinue)
                end
                if JR.call(JR.get(JR.lget(f, :moving), :linkedGDGameLayerList), :jm_contains, [JR.lget(f, :center)]) do
                    JR.lset(f, :selectedCenter, JR.lget(f, :i))
                    throw(:jbreak)
                end
                l_nextDistance = GDInstructionOperands.jm_distanceToClosestEdge(JR.lget(f, :center), JR.lget(f, :moving))
                if (l_nextDistance < JR.lget(f, :distance)) do
                    JR.lset(f, :distance, l_nextDistance)
                    JR.lset(f, :selectedCenter, JR.lget(f, :i))
                end
            end)
            if (JR.lget(f, :selectedCenter) < 0) do
                throw(:jcontinue)
            end
            JR.lset(f, :center, JR.call(l_centers, :jm_get, [JR.lget(f, :selectedCenter)]))
            if !JR.call(JR.get(JR.lget(f, :moving), :linkedGDGameLayerList), :jm_contains, [JR.lget(f, :center)]) do
                GDInstruction.jm_link(JR.lget(f, :moving), JR.lget(f, :center))
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(JR.lget(f, :moving), :gdObject), "__RectangleMovement.Linked", true])
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(JR.lget(f, :moving), :gdObject), "__RectangleMovement.DistanceToClosestEdge", JR.lget(f, :distance)])
            end
            l_path = JR.get(JR.lget(f, :moving), :rectanglePath)
            JR.call(l_path, :jm_set, ["SetLeft", GDInstructionOperands.jm_edgeCoordinate(JR.lget(f, :center), "BoundingBoxLeft")])
            JR.call(l_path, :jm_set, ["SetRight", GDInstructionOperands.jm_edgeCoordinate(JR.lget(f, :center), "BoundingBoxRight")])
            JR.call(l_path, :jm_set, ["SetTop", GDInstructionOperands.jm_edgeCoordinate(JR.lget(f, :center), "BoundingBoxTop")])
            JR.call(l_path, :jm_set, ["SetBottom", GDInstructionOperands.jm_edgeCoordinate(JR.lget(f, :center), "BoundingBoxBottom")])
            if l_chooseCorner do
                JR.call(l_path, :jm_nearestCorner, [GDInstructionOperands.jm_movingCenter(JR.lget(f, :moving), true), GDInstructionOperands.jm_movingCenter(JR.lget(f, :moving), false)])
            end
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_withUnlinkOnDelete(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :unlinkOnDelete, true)
        throw({:jreturn, this})
    end)
  end


  def jm_unlinkAll(p_owner) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_links = JR.get(p_owner, :linkedGDGameLayerList)
        (jloop_n197901 = fn jloop_n197901, l_n ->
          if (l_n >= 0) do
            l_partner = JR.call(l_links, :jm_get, [l_n])
            JR.call(JR.get(l_partner, :linkedGDGameLayerList), :jm_remove, [p_owner])
            jloop_n197901.(jloop_n197901, JR.int32(l_n - 1))
          end
        end
        jloop_n197901.(jloop_n197901, JR.int32(JR.call(l_links, :jm_size, []) - 1)))
        JR.call(l_links, :jm_clear, [])
    end)
  end


  def jm_link(p_first, p_second) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (((p_first == p_second) || JR.call(p_first, :jm_isDestroyed, [])) || JR.call(p_second, :jm_isDestroyed, [])) do
            throw({:jreturn, nil})
        end
        if !JR.call(JR.get(p_first, :linkedGDGameLayerList), :jm_contains, [p_second]) do
            JR.call(JR.get(p_first, :linkedGDGameLayerList), :jm_add, [p_second])
        end
        if !JR.call(JR.get(p_second, :linkedGDGameLayerList), :jm_contains, [p_first]) do
            JR.call(JR.get(p_second, :linkedGDGameLayerList), :jm_add, [p_first])
        end
    end)
  end


  def jm_bombCoordinate(p_position) when is_integer(p_position) do
    JR.class_init(__MODULE__)
    JR.int32(JR.int32(JR.jround(JR.fdiv((p_position * 1.0), (GDInstruction.jstatic_BOMB_CELL() * 1.0)))) * GDInstruction.jstatic_BOMB_CELL())
  end

  def jm_bombCoordinate(a1), do: JR.scall(GDInstructionOperands, :jm_bombCoordinate, [a1])


  def jm_canPutBomb(this, p_player) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_settings = "__behavior." <> JR.str(__MODULE__.jm_p(this, 1)) <> "."
        l_capacity = JR.int32(JR.d2i(JR.call(this, :jm_numericVariable, [JR.get(p_player, :gdObject), JR.str(l_settings) <> "BombCapacity"])))
        l_id = JR.int32(JR.d2i(JR.call(this, :jm_numericVariable, [JR.get(p_player, :gdObject), JR.str(l_settings) <> "Id"])))
        l_x = GDInstruction.jm_bombCoordinate(JR.call(JR.get(p_player, :gdObject), :jm_X, []))
        l_y = GDInstruction.jm_bombCoordinate(JR.call(JR.get(p_player, :gdObject), :jm_Y, []))
        JR.call(this, :jm_collectScene, [__MODULE__.jm_p(this, 2), JR.get(JR.get(this, :state), :bombCandidates)])
        JR.lset(f, :owned, 0)
        JR.jforeach(JR.get(JR.get(this, :state), :bombCandidates), fn jitem -> JR.lset(f, :bomb, jitem) end, fn ->
            if JR.call(JR.lget(f, :bomb), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            if ((JR.call(JR.get(JR.lget(f, :bomb), :gdObject), :jm_X, []) == l_x) && (JR.call(JR.get(JR.lget(f, :bomb), :gdObject), :jm_Y, []) == l_y)) do
                throw({:jreturn, false})
            end
            if (JR.call(this, :jm_numericVariable, [JR.get(JR.lget(f, :bomb), :gdObject), "__behavior." <> JR.str(__MODULE__.jm_p(this, 3)) <> ".PlayerId"]) == (l_id * 1.0)) do
                JR.lpostinc(f, :owned, 1, :int32)
            end
        end)
        throw({:jreturn, (JR.lget(f, :owned) < l_capacity)})
    end)
  end


  def jm_putBomb(this, p_player) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_factory = JR.call(JR.get(this, :namedObjects), :jm_get, [__MODULE__.jm_p(this, 2)])
        if ((l_factory == nil) || !__MODULE__.jm_canPutBomb(this, p_player)) do
            throw({:jreturn, nil})
        end
        l_settings = "__behavior." <> JR.str(__MODULE__.jm_p(this, 1)) <> "."
        l_id = JR.int32(JR.d2i(JR.call(this, :jm_numericVariable, [JR.get(p_player, :gdObject), JR.str(l_settings) <> "Id"])))
        l_range = JR.int32(JR.d2i(JR.call(this, :jm_numericVariable, [JR.get(p_player, :gdObject), JR.str(l_settings) <> "BombRange"])))
        l_x = GDInstruction.jm_bombCoordinate(JR.call(JR.get(p_player, :gdObject), :jm_X, []))
        l_y = GDInstruction.jm_bombCoordinate(JR.call(JR.get(p_player, :gdObject), :jm_Y, []))
        l_bomb = JR.call(l_factory, :jm_create, [JR.get(this, :state), l_x, l_y, ""])
        l_behavior = "__behavior." <> JR.str(__MODULE__.jm_p(this, 3)) <> "."
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(l_bomb, :gdObject), JR.str(l_behavior) <> "PlayerId", l_id])
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(l_bomb, :gdObject), JR.str(__MODULE__.jm_p(this, 3)) <> "::PlayerId", l_id])
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(l_bomb, :gdObject), JR.str(l_behavior) <> "ExplosionRange", l_range])
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(l_bomb, :gdObject), "IsOverlaping." <> JR.str(l_id), true])
        JR.call(JR.get(this, :state), :jm_resetObjectTimer, [l_bomb, "Detonator"])
        JR.put(JR.get(l_bomb, :gdObject), :zOrder, JR.int32(JR.int32(JR.get(JR.get(l_bomb, :gdObject), :placementDepthBase) + l_y) + GDInstruction.jstatic_BOMB_DEPTH()))
        JR.call(l_bomb, :jm_moveDXYZ, [0, 0, (JR.get(JR.get(l_bomb, :gdObject), :zOrder) - JR.call(l_bomb, :jm_getZP, []))])
        JR.call(JR.get(this, :state), :jm_updateDepth, [l_bomb])
    end)
  end


  def jm_bombContact(this, p_player, p_allow) when is_boolean(p_allow) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_key = "IsOverlaping." <> JR.str(JR.int32(JR.d2i(JR.call(this, :jm_numericVariable, [JR.get(p_player, :gdObject), "__behavior." <> JR.str(__MODULE__.jm_p(this, 1)) <> ".Id"]))))
        JR.call(this, :jm_collectScene, [__MODULE__.jm_p(this, 2), JR.get(JR.get(this, :state), :bombCandidates)])
        JR.jforeach(JR.get(JR.get(this, :state), :bombCandidates), fn jitem -> JR.lset(f, :bomb, jitem) end, fn ->
            if JR.call(JR.lget(f, :bomb), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            l_touching = GDInstruction.jm_intersects(p_player, JR.lget(f, :bomb))
            if p_allow do
                if l_touching do
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(JR.lget(f, :bomb), :gdObject), l_key, true])
                end
                throw(:jcontinue)
            end
            if JR.call(true, :jm_equals, [JR.call(JR.get(this, :variables), :jm_get, [JR.get(JR.lget(f, :bomb), :gdObject), l_key])]) do
                l_distance = JR.hypot(JR.int32(JR.call(JR.get(p_player, :gdObject), :jm_CenterX, []) - JR.call(JR.get(JR.lget(f, :bomb), :gdObject), :jm_CenterX, [])), JR.int32(JR.call(JR.get(p_player, :gdObject), :jm_CenterY, []) - JR.call(JR.get(JR.lget(f, :bomb), :gdObject), :jm_CenterY, [])))
                if (l_distance <= (GDInstruction.jstatic_BOMB_CLEARANCE() * 1.0)) do
                    throw(:jcontinue)
                end
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(JR.lget(f, :bomb), :gdObject), l_key, false])
            end
            if l_touching do
                JR.call(JR.get(JR.get(this, :state), :topDown), :jm_separate, [p_player, JR.lget(f, :bomb)])
            end
        end)
    end)
  end

  def jm_bombContact(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_bombContact, [this, a1, a2])


  def jm_calculateGridNeighbors(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
        l_neighbors = J.ArrayList.jnew()
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), l_neighbors])
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :cell, jitem) end, fn ->
            if JR.call(JR.lget(f, :cell), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            l_tile = JR.get(JR.lget(f, :cell), :gdObject)
            l_centerX = JR.call(l_tile, :jm_CenterX, [])
            l_centerY = JR.call(l_tile, :jm_CenterY, [])
            JR.lset(f, :count, 0)
            JR.lset(f, :row, -1)
            JR.jfor(fn -> (JR.lget(f, :row) <= 1) end, fn -> JR.lpostinc(f, :row, 1, :int32) end, fn ->
                JR.lset(f, :column, -1)
                JR.jfor(fn -> (JR.lget(f, :column) <= 1) end, fn -> JR.lpostinc(f, :column, 1, :int32) end, fn ->
                    l_x = JR.int32(l_centerX + JR.int32(JR.lget(f, :column) * JR.get(l_tile, :width)))
                    l_y = JR.int32(l_centerY + JR.int32(JR.lget(f, :row) * JR.get(l_tile, :width)))
                    JR.jforeach(l_neighbors, fn jitem -> JR.lset(f, :neighbor, jitem) end, fn ->
                        if ((JR.lget(f, :neighbor) == JR.lget(f, :cell)) || JR.call(JR.lget(f, :neighbor), :jm_isDestroyed, [])) do
                            throw(:jcontinue)
                        end
                        if __MODULE__.jm_linkPoint(this, JR.lget(f, :neighbor), JR.add(l_x, (JR.get(this, :originX) * JR.jabs(JR.get(JR.get(JR.lget(f, :neighbor), :gdObject), :scaleX)))), JR.add(l_y, (JR.get(this, :originY) * JR.jabs(JR.get(JR.get(JR.lget(f, :neighbor), :gdObject), :scaleY))))) do
                            JR.lpostinc(f, :count, 1, :int32)
                            throw(:jbreak)
                        end
                    end)
                end)
            end)
            JR.call(JR.get(this, :variables), :jm_set, [l_tile, GDInstructionOperands.jstatic_GRID_NEIGHBORS(), JR.lget(f, :count)])
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_linkHexagonalNeighbors(this, p_picked) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
        if (JR.alength(p_picked) == 1) do
            GDInstruction.jm_restrictLinkSource(JR.get(this, :selection), JR.aget(p_picked, 0))
        end
        l_neighbors = J.ArrayList.jnew()
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), l_neighbors])
        l_width = __MODULE__.jm_n(this, 3)
        l_row = (__MODULE__.jm_n(this, 4) * 0.75)
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :source, jitem) end, fn ->
            if JR.call(JR.lget(f, :source), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            JR.jforeach(l_neighbors, fn jitem -> JR.lset(f, :neighbor, jitem) end, fn ->
                if ((JR.lget(f, :neighbor) == JR.lget(f, :source)) || JR.call(JR.lget(f, :neighbor), :jm_isDestroyed, [])) do
                    throw(:jcontinue)
                end
                l_x = JR.add(JR.call(JR.get(JR.lget(f, :source), :gdObject), :jm_X, []), (JR.get(this, :originX) * JR.jabs(JR.get(JR.get(JR.lget(f, :neighbor), :gdObject), :scaleX))))
                l_y = JR.add(JR.call(JR.get(JR.lget(f, :source), :gdObject), :jm_Y, []), (JR.get(this, :originY) * JR.jabs(JR.get(JR.get(JR.lget(f, :neighbor), :gdObject), :scaleY))))
                if (((((__MODULE__.jm_linkPoint(this, JR.lget(f, :neighbor), (l_x + l_width), l_y) || __MODULE__.jm_linkPoint(this, JR.lget(f, :neighbor), (l_x - l_width), l_y)) || __MODULE__.jm_linkPoint(this, JR.lget(f, :neighbor), (l_x + (l_width / 2.0)), (l_y + l_row))) || __MODULE__.jm_linkPoint(this, JR.lget(f, :neighbor), (l_x - (l_width / 2.0)), (l_y + l_row))) || __MODULE__.jm_linkPoint(this, JR.lget(f, :neighbor), (l_x + (l_width / 2.0)), (l_y - l_row))) || __MODULE__.jm_linkPoint(this, JR.lget(f, :neighbor), (l_x - (l_width / 2.0)), (l_y - l_row))) do
                    GDInstruction.jm_link(JR.lget(f, :source), JR.lget(f, :neighbor))
                end
            end)
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_linkPoint(this, p_neighbor, p_x, p_y) when is_number(p_x) and is_number(p_y) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    _ = this
    JR.call(JR.get(JR.get(this, :state), :platforms), :jm_contains, [p_neighbor, JR.int32(JR.jround(p_x)), JR.int32(JR.jround(p_y))])
  end

  def jm_linkPoint(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_linkPoint, [this, a1, a2, a3])


  def jm_canReach(this, p_picked) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_result = JR.call(JR.get(this, :state), :jm_picks, [JR.get(this, :resultNode)])
        JR.call(l_result, :jm_reset, [])
        JR.call(this, :jm_collectScene, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
            JR.call(l_result, :jm_consider, [JR.lget(f, :candidate)])
        end)
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
        l_remaining = IdentityHashMap.jnew()
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
            if !JR.call(JR.lget(f, :candidate), :jm_isDestroyed, []) do
                JR.call(l_remaining, :jm_put, [JR.lget(f, :candidate), true])
            end
        end)
        l_queue = J.ArrayList.jnew()
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), l_queue])
        JR.lset(f, :head, 0)
        JR.lset(f, :distance, 0)
        JR.lset(f, :found, false)
        JR.jwhile(fn -> (JR.lget(f, :head) < JR.call(l_queue, :jm_size, [])) end, fn ->
            l_end = JR.call(l_queue, :jm_size, [])
            JR.jwhile(fn -> (JR.lget(f, :head) < l_end) end, fn ->
                l_source = JR.call(l_queue, :jm_get, [JR.lpostinc(f, :head, 1, :int32)])
                if JR.call(l_source, :jm_isDestroyed, []) do
                    throw(:jcontinue)
                end
                if (JR.lget(f, :distance) == 0) do
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(l_source, :gdObject), "__linkTools.weightSum", 0])
                end
                l_links = JR.get(l_source, :linkedGDGameLayerList)
                JR.lset(f, :i, 0)
                JR.jfor(fn -> (JR.lget(f, :i) < JR.call(l_links, :jm_size, [])) end, fn -> JR.lpostinc(f, :i, 1, :int32) end, fn ->
                    l_adjacent = JR.call(l_links, :jm_get, [JR.lget(f, :i)])
                    if (JR.call(l_remaining, :jm_remove, [l_adjacent]) == nil) do
                        throw(:jcontinue)
                    end
                    JR.call(l_result, :jm_include, [l_adjacent])
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(l_adjacent, :gdObject), "__linkTools.weightSum", JR.int32(JR.lget(f, :distance) + 1)])
                    JR.call(l_queue, :jm_add, [l_adjacent])
                    if !JR.lget(f, :found) do
                        __MODULE__.jm_pick(this, p_picked, l_adjacent)
                    end
                    JR.lset(f, :found, true)
                end)
            end)
            JR.lpostinc(f, :distance, 1, :int32)
        end)
        throw({:jreturn, (JR.get(this, :inverted) != JR.lget(f, :found))})
    end)
  end


  def jm_withCollisionPair(this, p_output, p_moving) when is_integer(p_output) and is_boolean(p_moving) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :resultNode, p_output)
        JR.put(this, :pairSelection, true)
        JR.put(this, :movingPair, p_moving)
        throw({:jreturn, this})
    end)
  end

  def jm_withCollisionPair(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_withCollisionPair, [this, a1, a2])


  def jm_selectPhysicsPairs(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_matches = JR.call(JR.get(this, :state), :jm_picks, [JR.get(this, :resultNode)])
        JR.call(l_matches, :jm_reset, [])
        l_targets = J.ArrayList.jnew()
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), l_targets])
        l_started = (JR.get(this, :type) == "Physics2::CollisionStarted")
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            JR.call(l_matches, :jm_consider, [JR.lget(f, :layer)])
        end)
        if !JR.get(this, :inverted) do
            JR.jforeach(l_targets, fn jitem -> JR.lset(f, :target, jitem) end, fn ->
                JR.call(l_matches, :jm_consider, [JR.lget(f, :target)])
            end)
        end
        JR.lset(f, :found, false)
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            if JR.call(JR.lget(f, :layer), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            JR.lset(f, :hit, false)
            JR.jforeach(l_targets, fn jitem -> JR.lset(f, :target, jitem) end, fn ->
                if (((JR.lget(f, :layer) != JR.lget(f, :target)) && !JR.call(JR.lget(f, :target), :jm_isDestroyed, [])) && JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_touching, [JR.lget(f, :layer), JR.lget(f, :target), l_started])) do
                    JR.lset(f, :hit, true)
                    if !JR.get(this, :inverted) do
                        JR.call(l_matches, :jm_include, [JR.lget(f, :target)])
                    end
                end
            end)
            if (JR.lget(f, :hit) != JR.get(this, :inverted)) do
                JR.call(l_matches, :jm_include, [JR.lget(f, :layer)])
                JR.lset(f, :found, true)
            end
        end)
        throw({:jreturn, JR.lget(f, :found)})
    end)
  end


  def jm_selectPair(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_matches = JR.call(JR.get(this, :state), :jm_picks, [JR.get(this, :resultNode)])
        JR.call(l_matches, :jm_reset, [])
        l_targets = J.ArrayList.jnew()
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), l_targets])
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            JR.call(l_matches, :jm_consider, [JR.lget(f, :layer)])
        end)
        JR.jforeach(l_targets, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            JR.call(l_matches, :jm_consider, [JR.lget(f, :layer)])
        end)
        JR.lset(f, :found, false)
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :source, jitem) end, fn ->
            if JR.call(JR.lget(f, :source), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            JR.lset(f, :blocked, false)
            JR.jforeach(l_targets, fn jitem -> JR.lset(f, :target, jitem) end, fn ->
                if ((JR.lget(f, :source) == JR.lget(f, :target)) || JR.call(JR.lget(f, :target), :jm_isDestroyed, [])) do
                    throw(:jcontinue)
                end
                l_a = JR.get(JR.lget(f, :source), :gdObject)
                l_b = JR.get(JR.lget(f, :target), :gdObject)
                l_x = (JR.call(l_a, :jm_X, []) - (JR.get(l_a, :boxOriginX) * abs(JR.get(l_a, :scaleX))))
                l_y = (JR.call(l_a, :jm_Y, []) - (JR.get(l_a, :boxOriginY) * abs(JR.get(l_a, :scaleY))))
                l_u = (JR.call(l_b, :jm_X, []) - (JR.get(l_b, :boxOriginX) * abs(JR.get(l_b, :scaleX))))
                l_v = (JR.call(l_b, :jm_Y, []) - (JR.get(l_b, :boxOriginY) * abs(JR.get(l_b, :scaleY))))
                if (((((l_x + (JR.get(l_a, :width) * 1.0)) <= l_u) || (l_x >= (l_u + (JR.get(l_b, :width) * 1.0)))) || ((l_y + (JR.get(l_a, :height) * 1.0)) <= l_v)) || (l_y >= (l_v + (JR.get(l_b, :height) * 1.0)))) do
                    throw(:jcontinue)
                end
                if JR.get(this, :inverted) do
                    JR.lset(f, :blocked, true)
                    throw(:jbreak)
                end
                if JR.get(this, :movingPair) do
                    if (((JR.get(this, :pairFrame) == JR.call(JR.get(this, :state), :jm_frameIndex, [])) && (JR.get(this, :previousPairX) == JR.call(l_a, :jm_X, []))) && (JR.get(this, :previousPairY) == JR.call(l_a, :jm_Y, []))) do
                        throw({:jexception, JR.exception("IllegalStateException", "Collision loop did not move " <> JR.str(JR.get(l_a, :name)))})
                    end
                    JR.put(this, :pairFrame, JR.call(JR.get(this, :state), :jm_frameIndex, []))
                    JR.put(this, :previousPairX, JR.call(l_a, :jm_X, []))
                    JR.put(this, :previousPairY, JR.call(l_a, :jm_Y, []))
                end
                JR.call(l_matches, :jm_include, [JR.lget(f, :source)])
                JR.call(l_matches, :jm_include, [JR.lget(f, :target)])
                throw({:jreturn, true})
            end)
            if (JR.get(this, :inverted) && !JR.lget(f, :blocked)) do
                JR.call(l_matches, :jm_include, [JR.lget(f, :source)])
                JR.lset(f, :found, true)
            end
        end)
        throw({:jreturn, JR.lget(f, :found)})
    end)
  end


  def jm_saveActionPair(this, p_source, p_target) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.aset(JR.get(this, :collisionContext), 0, p_source)
        JR.aset(JR.get(this, :collisionContext), 1, p_target)
        __MODULE__.jm_pick(this, JR.get(this, :collisionContext), p_source)
        l_targetIndex = JR.int32(JR.get(this, :collisionActionOffset) + JR.get(this, :collisionSlot))
        if ((JR.get(this, :collisionSlot) >= 0) && (l_targetIndex < JR.alength(JR.get(this, :collisionContext)))) do
            JR.aset(JR.get(this, :collisionContext), l_targetIndex, p_target)
        end
    end)
  end


  def jm_filteredContact(this, p_source, p_target) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_a = JR.get(p_source, :gdObject)
        l_b = JR.get(p_target, :gdObject)
        if (((JR.alength(JR.get(this, :parameters)) > 4) && (JR.int32(JR.call(l_a, :jm_Angle, [])) == 0)) && (JR.int32(JR.call(l_b, :jm_Angle, [])) == 0)) do
            l_tolerance = (if ("yes" == __MODULE__.jm_p(this, 4)), do: 1, else: 0)
            throw({:jreturn, ((((JR.int32(JR.call(l_a, :jm_X, []) + JR.get(l_a, :width)) >= JR.int32(JR.call(l_b, :jm_X, []) + l_tolerance)) && (JR.int32(JR.call(l_b, :jm_X, []) + JR.get(l_b, :width)) >= JR.int32(JR.call(l_a, :jm_X, []) + l_tolerance))) && (JR.int32(JR.call(l_a, :jm_Y, []) + JR.get(l_a, :height)) >= JR.int32(JR.call(l_b, :jm_Y, []) + l_tolerance))) && (JR.int32(JR.call(l_b, :jm_Y, []) + JR.get(l_b, :height)) >= JR.int32(JR.call(l_a, :jm_Y, []) + l_tolerance)))})
        end
        throw({:jreturn, GDInstruction.jm_intersects(p_source, p_target)})
    end)
  end


  def jm_collisionSelection(this, p_picked) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_targets = J.ArrayList.jnew()
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), l_targets])
        l_filter = (JR.get(this, :type) == "CollisionNP")
        l_selection = JR.call(JR.get(this, :state), :jm_picks, [JR.get(this, :resultNode)])
        if l_filter do
            JR.call(l_selection, :jm_reset, [])
        end
        JR.lset(f, :matched, false)
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :source, jitem) end, fn ->
            if JR.call(JR.lget(f, :source), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            JR.lset(f, :overlap, false)
            JR.jforeach(l_targets, fn jitem -> JR.lset(f, :target, jitem) end, fn ->
                if ((JR.lget(f, :source) == JR.lget(f, :target)) || JR.call(JR.lget(f, :target), :jm_isDestroyed, [])) do
                    throw(:jcontinue)
                end
                JR.lset(f, :overlap, (if l_filter, do: __MODULE__.jm_filteredContact(this, JR.lget(f, :source), JR.lget(f, :target)), else: GDInstruction.jm_intersects(JR.lget(f, :source), JR.lget(f, :target))))
                if JR.lget(f, :overlap) do
                    if (((l_filter && !JR.lget(f, :matched)) && !JR.get(this, :inverted)) && (JR.get(this, :collisionActionOffset) >= 0)) do
                        __MODULE__.jm_saveActionPair(this, JR.lget(f, :source), JR.lget(f, :target))
                    end
                    throw(:jbreak)
                end
            end)
            if l_filter do
                JR.call(l_selection, :jm_consider, [JR.lget(f, :source)])
                if (JR.get(this, :inverted) != JR.lget(f, :overlap)) do
                    if !JR.lget(f, :matched) do
                        __MODULE__.jm_pick(this, p_picked, JR.lget(f, :source))
                        __MODULE__.jm_pick(this, JR.get(this, :createSource), JR.lget(f, :source))
                    end
                    JR.call(l_selection, :jm_include, [JR.lget(f, :source)])
                    JR.lset(f, :matched, true)
                end
            else
                if (JR.lget(f, :overlap) != (JR.get(this, :type) == "AllCollide")) do
                throw({:jreturn, JR.get(this, :inverted)})
            end
            end
        end)
        throw({:jreturn, (if l_filter, do: JR.lget(f, :matched), else: !JR.get(this, :inverted))})
    end)
  end


  def jm_colliding(this, p_picked) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_candidates = J.ArrayList.jnew()
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), l_candidates])
        if ((JR.get(this, :iteratedCollisionTarget) && (JR.get(this, :collisionSlot) >= 0)) && (JR.get(this, :collisionSlot) < JR.alength(p_picked))) do
            l_iteration = JR.aget(p_picked, JR.get(this, :collisionSlot))
            if !JR.call(l_candidates, :jm_contains, [l_iteration]) do
                throw({:jreturn, JR.get(this, :inverted)})
            end
            JR.call(l_candidates, :jm_clear, [])
            JR.call(l_candidates, :jm_add, [l_iteration])
        end
        if (JR.get(this, :targetCollision) >= 0) do
            l_hits = JR.call(JR.get(this, :state), :jm_picks, [JR.get(this, :targetCollision)])
            JR.call(l_hits, :jm_reset, [])
            JR.lset(f, :found, false)
            JR.jforeach(l_candidates, fn jitem -> JR.lset(f, :second, jitem) end, fn ->
                JR.call(l_hits, :jm_consider, [JR.lget(f, :second)])
                if JR.call(JR.lget(f, :second), :jm_isDestroyed, []) do
                    throw(:jcontinue)
                end
                JR.lset(f, :contact, false)
                JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :first, jitem) end, fn ->
                    if (((JR.lget(f, :first) != JR.lget(f, :second)) && !JR.call(JR.lget(f, :first), :jm_isDestroyed, [])) && __MODULE__.jm_filteredContact(this, JR.lget(f, :first), JR.lget(f, :second))) do
                        JR.lset(f, :contact, true)
                        if (JR.get(this, :collisionActionOffset) >= 0) do
                            __MODULE__.jm_saveActionPair(this, JR.lget(f, :first), JR.lget(f, :second))
                        else
                            __MODULE__.jm_pick(this, JR.get(this, :collisionContext), JR.lget(f, :first))
                        end
                        if ((JR.get(this, :collisionSlot) >= 0) && (JR.get(this, :collisionSlot) < JR.alength(JR.get(this, :collisionContext)))) do
                            JR.aset(JR.get(this, :collisionContext), JR.get(this, :collisionSlot), JR.lget(f, :second))
                        end
                        throw(:jbreak)
                    end
                end)
                if (JR.lget(f, :contact) != JR.get(this, :inverted)) do
                    JR.call(l_hits, :jm_include, [JR.lget(f, :second)])
                    JR.lset(f, :found, true)
                end
            end)
            throw({:jreturn, JR.lget(f, :found)})
        end
        JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :first, jitem) end, fn ->
            if JR.call(JR.lget(f, :first), :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            JR.jforeach(l_candidates, fn jitem -> JR.lset(f, :second, jitem) end, fn ->
                if ((JR.lget(f, :first) == JR.lget(f, :second)) || JR.call(JR.lget(f, :second), :jm_isDestroyed, [])) do
                    throw(:jcontinue)
                end
                if GDInstruction.jm_intersects(JR.lget(f, :first), JR.lget(f, :second)) do
                    if JR.get(this, :inverted) do
                        throw({:jreturn, false})
                    end
                    if (JR.get(this, :collisionActionOffset) >= 0) do
                        __MODULE__.jm_saveActionPair(this, JR.lget(f, :first), JR.lget(f, :second))
                    end
                    __MODULE__.jm_pick(this, p_picked, JR.lget(f, :first))
                    if ((JR.get(this, :collisionSlot) >= 0) && (JR.get(this, :collisionSlot) < JR.alength(p_picked))) do
                        JR.aset(p_picked, JR.get(this, :collisionSlot), JR.lget(f, :second))
                    end
                    throw({:jreturn, true})
                end
            end)
        end)
        throw({:jreturn, JR.get(this, :inverted)})
    end)
  end


  def jm_dragCamera(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.call(JR.get(this, :state), :jm_startedTouches, []) > 0) && !JR.call(JR.get(this, :state), :jm_hasPointer, [JR.get(this, :cameraPointer)])) do
            JR.put(this, :cameraPointer, JR.call(JR.get(this, :state), :jm_startedId, [0]))
            JR.put(this, :previousPointerX, JR.call(JR.get(this, :state), :jm_touchCoordinate, [JR.get(this, :cameraPointer), true]))
            JR.put(this, :previousPointerY, JR.call(JR.get(this, :state), :jm_touchCoordinate, [JR.get(this, :cameraPointer), false]))
        end
        if !JR.call(JR.get(this, :state), :jm_hasPointer, [JR.get(this, :cameraPointer)]) do
            JR.put(this, :cameraPointer, -1)
            throw({:jreturn, nil})
        end
        l_name = __MODULE__.jm_s(this, 2)
        l_direction = __MODULE__.jm_s(this, 3)
        l_x = JR.call(JR.get(this, :state), :jm_touchCoordinate, [JR.get(this, :cameraPointer), true])
        l_y = JR.call(JR.get(this, :state), :jm_touchCoordinate, [JR.get(this, :cameraPointer), false])
        l_dx = (if (l_direction == "vertical"), do: 0, else: JR.int32(JR.get(this, :previousPointerX) - l_x))
        l_dy = (if (l_direction == "horizontal"), do: 0, else: JR.int32(JR.get(this, :previousPointerY) - l_y))
        JR.put(this, :previousPointerX, l_x)
        JR.put(this, :previousPointerY, l_y)
        if JR.get(this, :roomView) do
            l_zoom = JR.call(JR.get(this, :state), :jm_cameraZoom, [l_name])
            JR.call(JR.get(this, :state), :jm_centerWorldView, [l_name, JR.int32(JR.call(JR.get(this, :state), :jm_cameraLeft, [l_name]) + JR.int32(JR.jround(JR.fdiv((l_dx * 1.0), l_zoom)))), JR.int32(JR.call(JR.get(this, :state), :jm_cameraTop, [l_name]) + JR.int32(JR.jround(JR.fdiv((l_dy * 1.0), l_zoom))))])
            throw({:jreturn, nil})
        end
        __MODULE__.jm_setCameraOrigin(this, l_name, JR.int32(JR.call(JR.get(this, :state), :jm_cameraLeft, [l_name]) + l_dx), JR.int32(JR.call(JR.get(this, :state), :jm_cameraTop, [l_name]) + l_dy))
    end)
  end


  def jm_withDistanceTargets(this, p_output) when is_integer(p_output) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :distanceTargets, true)
        JR.put(this, :resultNode, p_output)
        throw({:jreturn, this})
    end)
  end

  def jm_withDistanceTargets(this, a1), do: JR.scall(GDInstructionOperands, :jm_withDistanceTargets, [this, a1])


  def jm_selectDistanceTargets(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_result = JR.call(JR.get(this, :state), :jm_picks, [JR.get(this, :resultNode)])
        JR.call(l_result, :jm_reset, [])
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
        l_nearest = JR.call(JR.get(JR.get(this, :state), :nearestByNode), :jm_get, [JR.get(this, :nearestNode)])
        JR.lset(f, :matched, false)
        JR.rput(this, :selected, 0)
        JR.jfor(fn -> (JR.get(this, :selected) < JR.call(JR.get(this, :selection), :jm_size, [])) end, fn -> JR.postinc(this, :selected, 1, :auto) end, fn ->
            l_target = JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)])
            JR.call(l_result, :jm_consider, [l_target])
            if ((((l_nearest == nil) || (l_nearest == l_target)) || JR.call(l_nearest, :jm_isDestroyed, [])) || JR.call(l_target, :jm_isDestroyed, [])) do
                throw(:jcontinue)
            end
            l_dx = (JR.int32(JR.call(JR.get(l_target, :gdObject), :jm_CenterX, []) - JR.call(JR.get(l_nearest, :gdObject), :jm_CenterX, [])) * 1.0)
            l_dy = (JR.int32(JR.call(JR.get(l_target, :gdObject), :jm_CenterY, []) - JR.call(JR.get(l_nearest, :gdObject), :jm_CenterY, [])) * 1.0)
            if (JR.get(this, :inverted) != ((JR.hypot(l_dx, l_dy) < __MODULE__.jm_n(this, 2)))) do
                JR.call(l_result, :jm_include, [l_target])
                JR.lset(f, :matched, true)
            end
        end)
        throw({:jreturn, JR.lget(f, :matched)})
    end)
  end


  def jm_withNearestNode(this, p_node) when is_integer(p_node) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :nearestNode, p_node)
        throw({:jreturn, this})
    end)
  end

  def jm_withNearestNode(this, a1), do: JR.scall(GDInstructionOperands, :jm_withNearestNode, [this, a1])


  def jm_withObjectSlot(this, p_slot) when is_integer(p_slot) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :objectSlot, p_slot)
        throw({:jreturn, this})
    end)
  end

  def jm_withObjectSlot(this, a1), do: JR.scall(GDInstructionOperands, :jm_withObjectSlot, [this, a1])


  def jm_pick(this, p_picked, p_layer) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((JR.get(this, :objectSlot) >= 0) && (JR.get(this, :objectSlot) < JR.alength(p_picked))) do
            JR.aset(p_picked, JR.get(this, :objectSlot), p_layer)
        end
    end)
  end


  def jm_objects(this, p_name, p_index, p_picked) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_index) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_sceneIndex = (((p_index >= 0) && (p_name == JR.get(this, :pointerSelection))) && !(p_name == ""))
        if JR.instance_of(JR.call(JR.get(this, :arguments), :jm_get, [p_name]), GDGameLayer) do
            JR.call(JR.get(this, :selection), :jm_add, [JR.call(JR.get(this, :arguments), :jm_get, [p_name])])
        else
            if l_sceneIndex do
            JR.call(this, :jm_collectScene, [p_name, JR.get(this, :selection)])
        else
            JR.call(this, :jm_collect, [p_name, JR.get(this, :selection)])
        end
        end
        if ((((((((((((JR.get(this, :type) == "VarObjet") && JR.call(__MODULE__.jm_p(this, 3), :jm_contains, [".Variable("])) && !String.starts_with?(__MODULE__.jm_p(this, 3), JR.str(p_name) <> "."))) || JR.get(this, :platformCollisionSelection)) || (JR.get(this, :type) == "Raycast")) || (JR.get(this, :type) == "RaycastToPosition")) || (JR.get(this, :type) == "CollisionPoint")) || (JR.get(this, :type) == "PickRandomInstance")) || (JR.get(this, :type) == "AjoutHasard")) || String.starts_with?(JR.get(this, :type), "ObjectStack::Contains")) || (JR.get(this, :type) == "ObjectStack::HasOnTop")) do
            nil
        else
            if ((JR.get(this, :objectSlot) >= 0) && (JR.get(this, :objectSlot) < JR.alength(p_picked))) do
            JR.lset(f, :layer, JR.aget(p_picked, JR.get(this, :objectSlot)))
            if ((((JR.lget(f, :layer) != nil) && (JR.alength(JR.get(this, :instanceFilters)) > 0)) && (p_name == JR.get(JR.get(JR.lget(f, :layer), :gdObject), :name))) && !JR.call(JR.get(this, :selection), :jm_contains, [JR.lget(f, :layer)])) do
                throw({:jreturn, false})
            end
            if ((JR.lget(f, :layer) != nil) && (((p_name == JR.get(JR.get(JR.lget(f, :layer), :gdObject), :name)) || JR.call(JR.get(this, :selection), :jm_contains, [JR.lget(f, :layer)])))) do
                JR.call(JR.get(this, :selection), :jm_clear, [])
                JR.call(JR.get(this, :selection), :jm_add, [JR.lget(f, :layer)])
            end
        else
            JR.jforeach(p_picked, fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
                if ((((JR.lget(f, :layer) != nil) && (JR.alength(JR.get(this, :instanceFilters)) > 0)) && (p_name == JR.get(JR.get(JR.lget(f, :layer), :gdObject), :name))) && !JR.call(JR.get(this, :selection), :jm_contains, [JR.lget(f, :layer)])) do
                    throw({:jreturn, false})
                end
                if ((JR.lget(f, :layer) != nil) && (((p_name == JR.get(JR.get(JR.lget(f, :layer), :gdObject), :name)) || JR.call(JR.get(this, :selection), :jm_contains, [JR.lget(f, :layer)])))) do
                    JR.call(JR.get(this, :selection), :jm_clear, [])
                    JR.call(JR.get(this, :selection), :jm_add, [JR.lget(f, :layer)])
                    throw(:jbreak)
                end
            end)
        end
        end
        if ((JR.get(this, :createdOrbitTarget) && (p_index < 0)) && (JR.call(JR.get(this, :selection), :jm_size, []) > 1)) do
            JR.call(JR.call(JR.get(this, :selection), :jm_subList, [0, JR.int32(JR.call(JR.get(this, :selection), :jm_size, []) - 1)]), :jm_clear, [])
        end
        if (p_index >= 0) do
            if (p_index >= JR.call(JR.get(this, :selection), :jm_size, [])) do
                JR.call(JR.get(this, :selection), :jm_clear, [])
            else
                JR.lset(f, :layer, JR.call(JR.get(this, :selection), :jm_get, [p_index]))
                JR.call(JR.get(this, :selection), :jm_clear, [])
                if (!l_sceneIndex || JR.call(JR.get(this, :state), :jm_overPointer, [JR.lget(f, :layer), JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])])) do
                    JR.call(JR.get(this, :selection), :jm_add, [JR.lget(f, :layer)])
                    if l_sceneIndex do
                        JR.jforeach(JR.get(this, :instanceFilters), fn jitem -> JR.lset(f, :node, jitem) end, fn ->
                            JR.call(JR.call(JR.get(this, :state), :jm_picks, [JR.lget(f, :node)]), :jm_restrict, [JR.get(this, :selection)])
                        end)
                    end
                end
            end
        end
        if JR.get(this, :behaviorAction) do
            JR.lset(f, :action, JR.call(JR.get(this, :behaviorExpressions), :jm_get, [JR.get(this, :type)]))
            (jloop_n217731 = fn jloop_n217731, l_i ->
              if (l_i < JR.call(JR.get(this, :selection), :jm_size, [])) do
                JR.rput(this, :selected, l_i)
                JR.call(JR.lget(f, :action), :jm_applyTo, [this, JR.call(JR.get(this, :selection), :jm_get, [l_i]), JR.get(this, :healthDefaults)])
                jloop_n217731.(jloop_n217731, JR.int32(l_i + 1))
              end
            end
            jloop_n217731.(jloop_n217731, 0))
            throw({:jreturn, true})
        end
        if JR.get(this, :pairSelection) do
            throw({:jreturn, __MODULE__.jm_selectPair(this)})
        end
        if ((JR.get(this, :resultNode) >= 0) && (((JR.get(this, :type) == "Physics2::Collision") || (JR.get(this, :type) == "Physics2::CollisionStarted")))) do
            throw({:jreturn, __MODULE__.jm_selectPhysicsPairs(this)})
        end
        if (((JR.get(this, :type) == "NoneCollide") || (JR.get(this, :type) == "AllCollide")) || (((JR.get(this, :type) == "CollisionNP") && (JR.get(this, :resultNode) >= 0)))) do
            throw({:jreturn, __MODULE__.jm_collisionSelection(this, p_picked)})
        end
        if (JR.get(this, :type) == "CollisionNP") do
            throw({:jreturn, __MODULE__.jm_colliding(this, p_picked)})
        end
        if ((JR.get(this, :type) == "RaycastToPosition") || (JR.get(this, :type) == "Raycast")) do
            if (JR.get(this, :resultNode) >= 0) do
                JR.call(JR.call(JR.get(this, :state), :jm_picks, [JR.get(this, :resultNode)]), :jm_reset, [])
            end
            throw({:jreturn, __MODULE__.jm_raycast(this, p_picked)})
        end
        if ((((JR.get(this, :resultNode) >= 0) || (JR.get(this, :type) == "PickRandomInstance")) || (JR.get(this, :type) == "AjoutHasard")) || (JR.get(this, :type) == "EstTourne")) do
            l_matches = JR.call(JR.get(this, :state), :jm_picks, [JR.get(this, :resultNode)])
            JR.call(l_matches, :jm_reset, [])
            if ((JR.get(this, :type) == "PickRandomInstance") || (JR.get(this, :type) == "AjoutHasard")) do
                l_chosen = JR.call(l_matches, :jm_choose, [JR.get(this, :selection), JR.get(JR.get(this, :state), :instanceRandom)])
                if (l_chosen && !JR.get(this, :inverted)) do
                    JR.call(l_matches, :jm_restrict, [JR.get(this, :selection)])
                    __MODULE__.jm_pick(this, p_picked, JR.call(JR.get(this, :selection), :jm_get, [0]))
                end
                throw({:jreturn, (JR.get(this, :inverted) != l_chosen)})
            end
            if (JR.get(this, :type) == "EstTourne") do
                l_targets = J.ArrayList.jnew()
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), l_targets])
                throw({:jreturn, JR.call(l_matches, :jm_facing, [JR.get(this, :selection), l_targets, __MODULE__.jm_n(this, 2), JR.get(this, :inverted)])})
            end
            JR.lset(f, :found, false)
            JR.rput(this, :selected, 0)
            JR.jfor(fn -> (JR.get(this, :selected) < JR.call(JR.get(this, :selection), :jm_size, [])) end, fn -> JR.postinc(this, :selected, 1, :auto) end, fn ->
                JR.lset(f, :layer, JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)]))
                JR.call(l_matches, :jm_consider, [JR.lget(f, :layer)])
                if (!JR.call(JR.lget(f, :layer), :jm_isDestroyed, []) && (JR.get(this, :inverted) != __MODULE__.jm_test(this, JR.lget(f, :layer)))) do
                    JR.call(l_matches, :jm_include, [JR.lget(f, :layer)])
                    if !JR.lget(f, :found) do
                        if ("CollisionPoint" == JR.get(this, :type)) do
                            __MODULE__.jm_pick(this, p_picked, JR.lget(f, :layer))
                        end
                        __MODULE__.jm_pick(this, JR.get(this, :createSource), JR.lget(f, :layer))
                    end
                    JR.lset(f, :found, true)
                end
            end)
            throw({:jreturn, JR.lget(f, :found)})
        end
        if (JR.get(this, :type) == "PickNearest") do
            JR.call(JR.get(JR.get(this, :state), :nearestByNode), :jm_remove, [JR.get(this, :nearestNode)])
            if JR.call(JR.get(this, :selection), :jm_isEmpty, []) do
                throw({:jreturn, false})
            end
            l_x = __MODULE__.jm_n(this, 1)
            l_y = __MODULE__.jm_n(this, 2)
            JR.lset(f, :nearest, JR.call(JR.get(this, :selection), :jm_get, [0]))
            JR.lset(f, :best, JR.hypot(((JR.call(JR.get(JR.lget(f, :nearest), :gdObject), :jm_CenterX, []) * 1.0) - l_x), ((JR.call(JR.get(JR.lget(f, :nearest), :gdObject), :jm_CenterY, []) * 1.0) - l_y)))
            JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
                l_distance = JR.hypot(((JR.call(JR.get(JR.lget(f, :candidate), :gdObject), :jm_CenterX, []) * 1.0) - l_x), ((JR.call(JR.get(JR.lget(f, :candidate), :gdObject), :jm_CenterY, []) * 1.0) - l_y))
                if (if JR.get(this, :inverted), do: (l_distance > JR.lget(f, :best)), else: (l_distance < JR.lget(f, :best))) do
                    JR.lset(f, :nearest, JR.lget(f, :candidate))
                    JR.lset(f, :best, l_distance)
                end
            end)
            __MODULE__.jm_pick(this, p_picked, JR.lget(f, :nearest))
            if (JR.get(this, :nearestNode) >= 0) do
                JR.call(JR.get(JR.get(this, :state), :nearestByNode), :jm_put, [JR.get(this, :nearestNode), JR.lget(f, :nearest)])
            end
            throw({:jreturn, true})
        end
        if ((JR.get(this, :nearestNode) >= 0) && JR.call(JR.get(this, :selection), :jm_contains, [JR.call(JR.get(JR.get(this, :state), :nearestByNode), :jm_get, [JR.get(this, :nearestNode)])])) do
            JR.call(JR.get(this, :selection), :jm_clear, [])
            JR.call(JR.get(this, :selection), :jm_add, [JR.call(JR.get(JR.get(this, :state), :nearestByNode), :jm_get, [JR.get(this, :nearestNode)])])
        end
        if (JR.get(this, :type) == "PickedInstancesCount") do
            throw({:jreturn, (JR.get(this, :inverted) != __MODULE__.jm_matches(this, JR.call(this, :jm_pickedCount, [p_name, JR.get(this, :selection)]), 1))})
        end
        JR.lset(f, :action, ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((String.starts_with?(JR.get(this, :type), "LevelSelector::LevelSelector::") && !String.ends_with?(JR.get(this, :type), "::IsAnyLevelChosen"))) || (JR.get(this, :orbitDefaults) != GDInstruction.jstatic_NO_ORBIT())) || (JR.get(this, :type) == "ObjectStack::ObjectStack::AddOnTop")) || (JR.get(this, :type) == "ObjectStack::ObjectStack::Remove")) || (JR.get(this, :type) == "ObjectStack::ObjectStack::Clear")) || String.starts_with?(JR.get(this, :type), "Recolorizer::")) || (JR.get(this, :type) == "PlayingCard::PlayingCard::SetCardId")) || (JR.get(this, :type) == "GamepadTester::GamepadTester::SetPlayerId")) || (JR.get(this, :type) == "CancellableDraggable::CancellableDraggable::CancelLastDragging")) || (JR.get(this, :type) == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS")) || (JR.get(this, :type) == "Sticker::Sticker::Unstick")) || (JR.get(this, :type) == "ObjectStack::ObjectStack::MoveInto")) || (JR.get(this, :type) == "ObjectStack::ObjectStack::Shuffle")) || (JR.get(this, :type) == "ThreeDFlip::ThreeDFlip::Flip")) || (JR.get(this, :type) == "Territory::Territory::Initialize")) || (JR.get(this, :type) == "PathPainter::PathPainter::Abort")) || (JR.get(this, :type) == "PathPainter::PathPainter::Reset")) || (JR.get(this, :type) == "PathPainter::PathPainter::DrawPathOnField")) || (JR.get(this, :type) == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked")) || ((String.starts_with?(JR.get(this, :type), "Turret::Turret::") && !(JR.get(this, :type) == "Turret::Turret::IsMoving")))) || (JR.get(this, :type) == "ThreeDFlip::ThreeDFlip::FlipToSecond")) || ((String.starts_with?(JR.get(this, :type), "Flash::Flash") && !String.ends_with?(JR.get(this, :type), "::IsFlashing")))) || (JR.get(this, :type) == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity")) || String.starts_with?(JR.get(this, :type), "VideoAction::")) || (JR.get(this, :type) == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod")) || (JR.get(this, :type) == "ObjectSpawner::ObjectSpawner::SpawnObject")) || ((((String.starts_with?(JR.get(this, :type), "MarchingSquares::MarchingSquaresBehavior::") && !String.ends_with?(JR.get(this, :type), "::ContainsPoint")) && !String.ends_with?(JR.get(this, :type), "::CheckFieldValue")) && !String.ends_with?(JR.get(this, :type), "::CheckFillOutside")))) || String.starts_with?(JR.get(this, :type), "PrimitiveDrawing::")) || ((String.starts_with?(JR.get(this, :type), "Physics2::Add") && JR.call(JR.get(this, :type), :jm_contains, ["Joint"])))) || (JR.get(this, :type) == "Physics2::SetFixedRotation")) || (JR.get(this, :type) == "Physics2::SetDynamic")) || (JR.get(this, :type) == "Physics2::ApplyImpulse")) || (JR.get(this, :type) == "Physics2::ApplyForceTowardPosition")) || (JR.get(this, :type) == "Physics2::SetStatic")) || (JR.get(this, :type) == "Physics2::LinearVelocityX")) || (JR.get(this, :type) == "Physics2::LinearVelocityY")) || (JR.get(this, :type) == "Physics2::LinearVelocityAngle")) || (JR.get(this, :type) == "Physics2::LinearDamping")) || (JR.get(this, :type) == "Physics2::ApplyForce")) || (JR.get(this, :type) == "Physics2::ApplyImpulseTowardPosition")) || (JR.get(this, :type) == "Physics2::ApplyPolarImpulse")) || (JR.get(this, :type) == "Physics2::ApplyPolarForce")) || (JR.get(this, :type) == "Physics2::ApplyTorque")) || (JR.get(this, :type) == "ModVarObjet")) || (JR.get(this, :type) == "OpacityCapability::OpacityBehavior::SetValue")) || (JR.get(this, :type) == "Player::PlayerBehavior::PutBomb")) || (JR.get(this, :type) == "Player::PlayerBehavior::AllowToWalkOnBomb")) || (JR.get(this, :type) == "Player::PlayerBehavior::SeparateFromBomb")) || (JR.get(this, :type) == "PauseObjectTimer")) || (JR.get(this, :type) == "UnPauseObjectTimer")) || (JR.get(this, :type) == "RemoveObjectTimer")) || (JR.get(this, :type) == "Delete")) || (JR.get(this, :type) == "ResetObjectTimer")) || (JR.get(this, :type) == "SetNumberObjectVariable")) || (JR.get(this, :type) == "Tween::TweenBehavior::AddObjectPositionTween2")) || (JR.get(this, :type) == "Tween::TweenBehavior::AddObjectOpacityTween2")) || (JR.get(this, :type) == "Tween::AddObjectOpacityTween")) || (JR.get(this, :type) == "Tween::AddObjectScaleTween")) || (JR.get(this, :type) == "Tween::AddObjectAngleTween")) || (JR.get(this, :type) == "Tween::AddObjectPositionTween")) || (JR.get(this, :type) == "Tween::AddObjectPositionXTween")) || (JR.get(this, :type) == "Tween::AddObjectPositionYTween")) || (JR.get(this, :type) == "Tween::TweenBehavior::AddObjectPositionXTween2")) || (JR.get(this, :type) == "Tween::TweenBehavior::AddObjectPositionYTween2")) || (JR.get(this, :type) == "Tween::TweenBehavior::AddObjectScaleTween2")) || (JR.get(this, :type) == "SetCenter")) || (JR.get(this, :type) == "SetCenterX")) || (JR.get(this, :type) == "SetCenterY")) || (JR.get(this, :type) == "FlippableCapability::FlippableBehavior::FlipY")) || (JR.get(this, :type) == "FlippableCapability::FlippableBehavior::FlipX")) || (JR.get(this, :type) == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress")) || (JR.get(this, :type) == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl")) || (JR.get(this, :type) == "ActivateBehavior")) || String.starts_with?(JR.get(this, :type), "TopDownMovementBehavior::Simulate")) || (JR.get(this, :type) == "AdvancedJump::HorizontalDash::SimulateDashKey")) || (JR.get(this, :type) == "AdvancedJump::DiveDash::SimulateDiveKey")) || String.starts_with?(JR.get(this, :type), "HedgehogPlatformer::HedgehogCharacter::Simulate")) || (JR.get(this, :type) == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey")) || (JR.get(this, :type) == "PlatformBehavior::SimulateLeftKey")) || (JR.get(this, :type) == "PlatformBehavior::SimulateRightKey")) || (JR.get(this, :type) == "PlatformBehavior::SimulateJumpKey")) || (JR.get(this, :type) == "PlatformBehavior::SimulateUpKey")) || (JR.get(this, :type) == "PlatformBehavior::SimulateDownKey")) || (JR.get(this, :type) == "PlatformBehavior::SimulateLadderKey")) || (JR.get(this, :type) == "TextContainerCapability::TextContainerBehavior::SetValue")) || (JR.get(this, :type) == "TextInput::TextInputObject::SetText")) || (JR.get(this, :type) == "TextObject::String")) || (JR.get(this, :type) == "EnableEffect")) || (JR.get(this, :type) == "SetEffectStringParameter")) || (JR.get(this, :type) == "SetEffectDoubleParameter")) || (JR.get(this, :type) == "SnapToGrid::SnapObjectToVirtualGrid")) || (JR.get(this, :type) == "SetStringObjectVariable")) || (JR.get(this, :type) == "SetBooleanObjectVariable")) || (JR.get(this, :type) == "SetObjectVariableAsBoolean")) || (JR.get(this, :type) == "Sticker::Sticker::Stick")) || (JR.get(this, :type) == "ToggleObjectVariableAsBoolean")) || (JR.get(this, :type) == "PushStringToObjectVariable")) || (JR.get(this, :type) == "PushNumberToObjectVariable")) || (JR.get(this, :type) == "ObjectVariableRemoveAt")) || (JR.get(this, :type) == "PlatformBehavior::SetCanJump")) || (JR.get(this, :type) == "PlatformBehavior::JumpSpeed")) || (JR.get(this, :type) == "PlatformBehavior::SimulateControl")) || (JR.get(this, :type) == "PlatformBehavior::JumpSustainTime")) || (JR.get(this, :type) == "PlatformBehavior::Gravity")) || (JR.get(this, :type) == "PlatformBehavior::MaxFallingSpeed")) || (JR.get(this, :type) == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight")) || (JR.get(this, :type) == "PlatformerTrajectory::PlatformerEvaluator::DrawJump")) || (JR.get(this, :type) == "SetX")) || (JR.get(this, :type) == "SetY")) || (JR.get(this, :type) == "Show")) || (JR.get(this, :type) == "Hide")) || (JR.get(this, :type) == "BehaviorRemapper::RemapForPlatformer::SetCustom")) || (JR.get(this, :type) == "PauseAnimation")) || (JR.get(this, :type) == "PlayAnimation")) || (JR.get(this, :type) == "AnimatableCapability::AnimatableBehavior::PauseAnimation")) || (JR.get(this, :type) == "AnimatableCapability::AnimatableBehavior::PlayAnimation")) || (JR.get(this, :type) == "BBText::SetWrappingWidth")) || (JR.get(this, :type) == "BBText::SetColor")) || (JR.get(this, :type) == "TextObject::Text::SetFontSize")) || (JR.get(this, :type) == "TextObject::Scale")) || (JR.get(this, :type) == "TextObject::WrappingWidth")) || (JR.get(this, :type) == "ResourceBar::ResourceBar::SetValue")) || (JR.get(this, :type) == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue")) || (JR.get(this, :type) == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue")) || (JR.get(this, :type) == "Tween::StopTween")) || (JR.get(this, :type) == "Tween::TweenBehavior::AddObjectVariableTween3")) || (JR.get(this, :type) == "Tween::TweenBehavior::AddObjectOpacityTween3")) || ((String.starts_with?(JR.get(this, :type), "AbilityBar::AbilityBar::") && !String.ends_with?(JR.get(this, :type), "::WasTriggered")))) || (JR.get(this, :type) == "ScoreCounter::ScoreCounter::SetScore")) || (JR.get(this, :type) == "PanelSpriteButton::PanelSpriteButton::SetLabelText")) || (JR.get(this, :type) == "PanelSpriteButton::PanelSpriteButton::SetOpacity")) || (JR.get(this, :type) == "PanelSpriteButton::PanelSpriteButton::Activate")) || (JR.get(this, :type) == "TopDownMovementBehavior::MaxSpeed")) || (JR.get(this, :type) == "TopDownMovementBehavior::Deceleration")) || String.starts_with?(JR.get(this, :type), "TileMap::Set")) || (JR.get(this, :type) == "TopDownMovementBehavior::IgnoreDefaultControls")) || (JR.get(this, :type) == "ChangeLayer")) || (JR.get(this, :type) == "ChangeScaleWidth")) || (JR.get(this, :type) == "ChangeScaleHeight")) || (JR.get(this, :type) == "SetXY")) || (JR.get(this, :type) == "MettreXY")) || (JR.get(this, :type) == "MettreX")) || (JR.get(this, :type) == "MettreY")) || (JR.get(this, :type) == "Health::Health::Hit")) || (JR.get(this, :type) == "Health::Health::SetHealth")) || (JR.get(this, :type) == "MagneticEffect::MagneticEffect::Attraction")) || (JR.get(this, :type) == "MagneticEffect::MagneticEffect::StopAttraction")) || ((String.starts_with?(JR.get(this, :type), "RectangleMovement::RectangleMovement::") && !JR.call(JR.get(this, :type), :jm_contains, ["::Is"])))) || (JR.get(this, :type) == "CurvedMovement::SpeedPathMovement::SetPath")) || (JR.get(this, :type) == "CurvedMovement::SpeedPathMovement::SetPositionOnPath")) || (JR.get(this, :type) == "CurvedMovement::SpeedPathMovement::AccelarateAt")) || (JR.get(this, :type) == "AddForceVers")) || (JR.get(this, :type) == "AddForceTowardObject")) || (JR.get(this, :type) == "PutAroundPosition")) || (JR.get(this, :type) == "PutAroundObject")) || (JR.get(this, :type) == "AddForceAL")) || (JR.get(this, :type) == "AddForceXY")) || (JR.get(this, :type) == "ChangeScale")) || (JR.get(this, :type) == "ChangePlan")) || (JR.get(this, :type) == "SetZOrder")) || (JR.get(this, :type) == "AnimatableCapability::AnimatableBehavior::SetSpeedScale")) || (JR.get(this, :type) == "SpineObject::SpineObject::SetAnimation")) || (JR.get(this, :type) == "ChangeAnimationSpeedScale")) || (JR.get(this, :type) == "PlatformBehavior::MaxSpeed")) || (JR.get(this, :type) == "FlipX")) || (JR.get(this, :type) == "AnimatableCapability::AnimatableBehavior::SetName")) || String.starts_with?(JR.get(this, :type), "Bounce::Bounce::BounceOff")) || (JR.get(this, :type) == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked")) || (JR.get(this, :type) == "DraggablePhysics::DraggablePhysics::SetMaxForce")) || (JR.get(this, :type) == "DraggablePhysics::DraggablePhysics::SetMouseButton")) || (JR.get(this, :type) == "DraggablePhysics::DraggablePhysics::SetFrequency")) || (JR.get(this, :type) == "DraggablePhysics::DraggablePhysics::SetDamping")) || (JR.get(this, :type) == "DraggablePhysics::DraggablePhysics::ReleaseDrag")) || (JR.get(this, :type) == "PanelSpriteSlider::PanelSpriteSlider::SetValue")) || (JR.get(this, :type) == "PanelSpriteSlider::PanelSpriteSlider::Activate")) || (JR.get(this, :type) == "ScalableCapability::ScalableBehavior::SetX")) || (JR.get(this, :type) == "ScalableCapability::ScalableBehavior::SetY")) || (JR.get(this, :type) == "ResizableCapability::ResizableBehavior::SetWidth")) || (JR.get(this, :type) == "ResizableCapability::ResizableBehavior::SetHeight")) || (JR.get(this, :type) == "FaceForward::FaceForward::SetRotationSpeed")) || (JR.get(this, :type) == "Checkbox::Checkbox::SetChecked")) || (JR.get(this, :type) == "DraggableSliderControl::DraggableSliderControl::SetValue")) || (JR.get(this, :type) == "DraggableSliderControl::DraggableSliderControl::SetValueMax")) || (JR.get(this, :type) == "BitmapText::SetTint")) || (JR.get(this, :type) == "BitmapText::BitmapTextObject::SetText")) || (JR.get(this, :type) == "BitmapText::BitmapTextObject::SetOpacity")) || (JR.get(this, :type) == "ScalableCapability::ScalableBehavior::SetValue")) || (JR.get(this, :type) == "ChangeColor")) || (JR.get(this, :type) == "Opacity")) || (JR.get(this, :type) == "Rotate")) || (JR.get(this, :type) == "RotateTowardPosition")) || (JR.get(this, :type) == "TourneVersPos")) || (JR.get(this, :type) == "TourneVers")) || (JR.get(this, :type) == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick")) || (JR.get(this, :type) == "RotateTowardAngle")) || (JR.get(this, :type) == "TiledUnitsBar::TiledUnitsBar::SetValue")) || (JR.get(this, :type) == "TiledSpriteObject::Width")) || (JR.get(this, :type) == "TiledSpriteObject::SetOpacity")) || (JR.get(this, :type) == "TiledSpriteObject::XOffset")) || (JR.get(this, :type) == "TiledSpriteObject::YOffset")) || (JR.get(this, :type) == "SeparateFromObjects")) || (JR.get(this, :type) == "AddForceTowardPosition")) || (JR.get(this, :type) == "PathfindingBehavior::MaxSpeed")) || (JR.get(this, :type) == "PathfindingBehavior::SetDestination")) || (JR.get(this, :type) == "NavMeshPathfinding::MoveTo")) || (JR.get(this, :type) == "CharacterMovement::ChooseAnimationDirection")) || (JR.get(this, :type) == "DrawPathfinding::DrawPathfinding::DrawPathfinding")) || (JR.get(this, :type) == "SetAngle")) || (JR.get(this, :type) == "ChangeDirection")) || (JR.get(this, :type) == "Arreter")) || (JR.get(this, :type) == "ClearForces")) || (JR.get(this, :type) == "ChangeSprite")) || (JR.get(this, :type) == "ChangeAnimation")) || (JR.get(this, :type) == "SetAnimationName")) || (JR.get(this, :type) == "AnimatableCapability::AnimatableBehavior::SetIndex")))
        l_end = JR.call(JR.get(this, :selection), :jm_size, [])
        JR.rput(this, :selected, 0)
        JR.jfor(fn -> (JR.get(this, :selected) < l_end) end, fn -> JR.postinc(this, :selected, 1, :auto) end, fn ->
            JR.lset(f, :layer, JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)]))
            if JR.lget(f, :action) do
                if (!(JR.get(this, :buttonFilter) == "") && (JR.get(this, :buttonInverted) == __MODULE__.jm_buttonMatches(this, JR.lget(f, :layer), JR.get(this, :buttonFilter)))) do
                    throw(:jcontinue)
                end
                if ((__MODULE__.jm_matchesNumbers(this, JR.get(JR.lget(f, :layer), :gdObject)) && __MODULE__.jm_matchesStrings(this, JR.get(JR.lget(f, :layer), :gdObject))) && __MODULE__.jm_matchesCaptions(this, JR.lget(f, :layer))) do
                    __MODULE__.jm_change(this, JR.lget(f, :layer))
                end
            else
                if (JR.get(this, :pointerFilter) && !JR.call(JR.get(this, :state), :jm_overPointer, [JR.lget(f, :layer), JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])])) do
                throw(:jcontinue)
            else
                if (JR.get(this, :inverted) != __MODULE__.jm_test(this, JR.lget(f, :layer))) do
                __MODULE__.jm_pick(this, p_picked, JR.lget(f, :layer))
                throw({:jreturn, true})
            end
            end
            end
        end)
        throw({:jreturn, JR.lget(f, :action)})
    end)
  end

  def jm_objects(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_objects, [this, a1, a2, a3])


  def jm_test(this, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ("GamepadTester::GamepadTester::PlayerId" == JR.get(this, :type)) do
            throw({:jreturn, ((JR.alength(JR.get(p_layer, :gamepadTester)) > 0) && __MODULE__.jm_matches(this, JR.get(JR.aget(JR.get(p_layer, :gamepadTester), 0), :player), 1))})
        end
        if ("ResizableCapability::ResizableBehavior::Width" == JR.get(this, :type)) do
            throw({:jreturn, __MODULE__.jm_matches(this, (if (JR.get(p_layer, :strokeSurface) == GDStrokeSurface.jstatic_EMPTY()), do: JR.get(JR.get(p_layer, :gdObject), :width), else: JR.call(JR.get(p_layer, :strokeSurface), :jm_width, [])), 2)})
        end
        if ("ResizableCapability::ResizableBehavior::Height" == JR.get(this, :type)) do
            throw({:jreturn, __MODULE__.jm_matches(this, (if (JR.get(p_layer, :strokeSurface) == GDStrokeSurface.jstatic_EMPTY()), do: JR.get(JR.get(p_layer, :gdObject), :height), else: JR.call(JR.get(p_layer, :strokeSurface), :jm_height, [])), 2)})
        end
        if String.starts_with?(JR.get(this, :type), "PathPainter::PathPainter::") do
            if !JR.call(JR.get(JR.get(this, :state), :fieldPaths), :jm_containsKey, [p_layer]) do
                throw({:jreturn, false})
            end
            l_path = JR.call(JR.get(JR.get(this, :state), :fieldPaths), :jm_get, [p_layer])
            l_x = JR.call(this, :jm_number, ["CursorX()"])
            l_y = JR.call(this, :jm_number, ["CursorY()"])
            if JR.call(l_path, :jm_step, [JR.call(JR.get(this, :state), :jm_frameIndex, []), JR.call(JR.get(this, :state), :jm_pointerDown, ["Left"]), l_x, l_y]) do
                JR.call(l_path, :jm_display, [p_layer, l_x, l_y])
            end
            if String.ends_with?(JR.get(this, :type), "::HasIntersectionWithBall") do
                l_fields = J.ArrayList.jnew()
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), l_fields])
                JR.jforeach(l_fields, fn jitem -> JR.lset(f, :field, jitem) end, fn ->
                    if (!JR.call(JR.lget(f, :field), :jm_isDestroyed, []) && JR.call(l_path, :jm_intersects, [JR.get(JR.lget(f, :field), :field), l_x, l_y])) do
                        throw({:jreturn, true})
                    end
                end)
                throw({:jreturn, false})
            end
            throw({:jreturn, JR.call(l_path, :jm_condition, [JR.get(this, :type)])})
        end
        l_anyType = JR.get(p_layer, :gdObject)
        if String.starts_with?(JR.get(this, :type), "PlayingCard::PlayingCard::Check") do
            throw({:jreturn, JR.call(this, :jm_checkCard, [p_layer, JR.get(this, :type), __MODULE__.jm_p(this, 1), __MODULE__.jm_p(this, 2)])})
        end
        if ("ObjectStack::ObjectStack::CheckHeight" == JR.get(this, :type)) do
            throw({:jreturn, ((JR.call(JR.call(JR.get(this, :state), :jm_stack, [p_layer]), :jm_size, []) * 1.0) == __MODULE__.jm_n(this, 2))})
        end
        if ("MarchingSquares::MarchingSquaresBehavior::ContainsPoint" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.get(p_layer, :field), :jm_contains, [__MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3)])})
        end
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFieldValue" == JR.get(this, :type)) do
            throw({:jreturn, (JR.call(JR.get(p_layer, :field), :jm_valueAt, [__MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3)]) > __MODULE__.jm_n(this, 4))})
        end
        if ("MarchingSquares::MarchingSquaresBehavior::CheckFillOutside" == JR.get(this, :type)) do
            throw({:jreturn, (JR.call(JR.get(p_layer, :field), :jm_fillOutside, []) == __MODULE__.jm_copySetting(this, 2))})
        end
        if ("ToggleSwitch::ToggleSwitch::IsChecked" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.call(p_layer, :jm_control, []), :jm_checked, [])})
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenToggled" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_justSwitched, [p_layer, JR.call(JR.get(this, :state), :jm_checked, [p_layer])])})
        end
        if ("PanelSpriteButton::PanelSpriteButton::IsActivated" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_enabled, [p_layer, "ButtonFSM"])})
        end
        if (((String.starts_with?(JR.get(this, :type), "ButtonStates::ButtonFSM::") || String.starts_with?(JR.get(this, :type), "PanelSpriteButton::PanelSpriteButton::"))) && (((((String.ends_with?(JR.get(this, :type), "::IsIdle") || String.ends_with?(JR.get(this, :type), "::IsClicked")) || String.ends_with?(JR.get(this, :type), "::IsPressed")) || String.ends_with?(JR.get(this, :type), "::IsPressedOutside")) || String.ends_with?(JR.get(this, :type), "::IsHovered")))) do
            l_buttonBehavior = (if String.starts_with?(JR.get(this, :type), "PanelSpriteButton::"), do: "ButtonFSM", else: __MODULE__.jm_p(this, 1))
            throw({:jreturn, (JR.call(JR.get(this, :state), :jm_enabled, [p_layer, l_buttonBehavior]) && __MODULE__.jm_buttonMatches(this, p_layer, JR.get(this, :type)))})
        end
        if (JR.get(this, :type) == "ObjectSpawner::ObjectSpawner::ObjectWasJustSpawned") do
            throw({:jreturn, JR.get(JR.call(JR.get(this, :state), :jm_spawner, [p_layer]), :spawned)})
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsChecked" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_checked, [p_layer])})
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_justSwitched, [p_layer, true])})
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_justSwitched, [p_layer, false])})
        end
        if ("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered" == JR.get(this, :type)) do
            throw({:jreturn, (JR.call(p_layer, :jm_isVisible, []) && JR.call(JR.get(this, :state), :jm_hovered, [p_layer, JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])]))})
        end
        if ("DraggablePhysics::DraggablePhysics::IsBeingDragged" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_dragging, [p_layer])})
        end
        if (("MultitouchJoystick::MultitouchJoystick::IsPressed" == JR.get(this, :type)) || ("MultitouchJoystick::MultitouchButton::IsPressed" == JR.get(this, :type))) do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_pressing, [p_layer])})
        end
        if ("MultitouchJoystick::MultitouchButton::IsReleased" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_clicked, [p_layer])})
        end
        if ("ObjectStack::ObjectStack::Height" == JR.get(this, :type)) do
            throw({:jreturn, __MODULE__.jm_matches(this, JR.call(JR.call(JR.get(this, :state), :jm_stack, [p_layer]), :jm_size, []), 2)})
        end
        if ("ObjectStack::ObjectStack::IsEmpty" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_stack, [p_layer]), :jm_isEmpty, [])})
        end
        if (((("ObjectStack::Contains" == JR.get(this, :type)) || ("ObjectStack::ContainsAt" == JR.get(this, :type))) || ("ObjectStack::HasOnTop" == JR.get(this, :type))) || ("ObjectStack::ContainsBetween" == JR.get(this, :type))) do
            l_owners = J.ArrayList.jnew()
            JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), l_owners])
            JR.jforeach(JR.get(this, :context), fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
                if ((JR.lget(f, :candidate) != nil) && JR.call(l_owners, :jm_contains, [JR.lget(f, :candidate)])) do
                    JR.call(l_owners, :jm_clear, [])
                    JR.call(l_owners, :jm_add, [JR.lget(f, :candidate)])
                    throw(:jbreak)
                end
            end)
            l_interval = (JR.get(this, :type) == "ObjectStack::ContainsBetween")
            l_at = (JR.get(this, :type) == "ObjectStack::ContainsAt")
            l_low = (if (l_interval || l_at), do: JR.int32(JR.d2i(__MODULE__.jm_n(this, 4))), else: 0)
            l_high = (if l_interval, do: JR.int32(JR.d2i(__MODULE__.jm_n(this, 5))), else: (if l_at, do: l_low, else: J.Integer.jstatic_MAX_VALUE()))
            JR.jforeach(l_owners, fn jitem -> JR.lset(f, :owner, jitem) end, fn ->
                l_stack = JR.call(JR.get(this, :state), :jm_stack, [JR.lget(f, :owner)])
                l_position = JR.call(l_stack, :jm_indexOf, [p_layer])
                if (l_position < 0) do
                    throw(:jcontinue)
                end
                if (JR.get(this, :type) == "ObjectStack::HasOnTop") do
                    if (l_position == JR.int32(JR.call(l_stack, :jm_size, []) - 1)) do
                        throw({:jreturn, true})
                    end
                else
                    if ((l_position >= l_low) && (l_position <= l_high)) do
                    throw({:jreturn, true})
                end
                end
            end)
            throw({:jreturn, false})
        end
        if ("ThreeDFlip::ThreeDFlip::IsFlipped" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_flipped, [p_layer])})
        end
        if ("AdvancedJump::AdvancedJump::CanCoyoteJump" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_canCoyoteJump, [p_layer])})
        end
        if ("AbilityBar::AbilityBar::WasTriggered" == JR.get(this, :type)) do
            throw({:jreturn, JR.call(JR.get(p_layer, :abilities), :jm_triggered, [__MODULE__.jm_s(this, 1)])})
        end
        if ("ScoreCounter::ScoreCounter::Score" == JR.get(this, :type)) do
            throw({:jreturn, __MODULE__.jm_matches(this, JR.call(p_layer, :jm_score, []), 1)})
        end
        if (JR.get(this, :type) == "Swipe::Swipe::IsDone") do
            l_gesture = JR.get(JR.get(this, :state), :objectSwipe)
            JR.put(l_gesture, :enabled, true)
            throw({:jreturn, (((JR.get(l_gesture, :endFrame) == JR.call(JR.get(this, :state), :jm_frameIndex, [])) && ((JR.int64(JR.get(l_gesture, :end) - JR.get(l_gesture, :start)) * 1.0) <= (JR.get(this, :swipeSeconds) * 1000.0))) && (JR.call(l_gesture, :jm_measure, ["Length"]) >= JR.get(this, :swipeDistance)))})
        end
        if (("DraggableSliderControl::DraggableSliderControl::IsBeingDragged" == JR.get(this, :type)) && JR.call(JR.get(this, :state), :jm_hasViewControl, [p_layer])) do
            throw({:jreturn, JR.call(JR.get(this, :state), :jm_draggingControl, [p_layer])})
        end
        if String.starts_with?(JR.get(this, :type), "RectangleMovement::RectangleMovement::Is") do
            throw({:jreturn, JR.call(JR.get(p_layer, :rectanglePath), :jm_matches, [JR.substring(JR.get(this, :type), JR.add(JR.call(JR.get(this, :type), :jm_lastIndexOf, [?:]), 1))])})
        end
        if (String.starts_with?(JR.get(this, :type), "Flash::Flash") && String.ends_with?(JR.get(this, :type), "::IsFlashing")) do
            l_kind = JR.substring(JR.get(this, :type), 7, JR.call(JR.get(this, :type), :jm_lastIndexOf, ["::"]))
            throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_flash, [p_layer, __MODULE__.jm_p(this, 1), l_kind, 0.1]), :jm_running, [])})
        end
        if (JR.get(this, :type) == "CurvedMovement::SpeedPathMovement::Speed") do
            throw({:jreturn, __MODULE__.jm_matches(this, JR.call(JR.get(JR.get(this, :state), :curves), :jm_speed, [p_layer]), 2)})
        end
        if (JR.get(this, :type) == "Player::PlayerBehavior::CanPutBomb") do
            throw({:jreturn, __MODULE__.jm_canPutBomb(this, p_layer)})
        end
        if JR.call(JR.get(this, :behaviorExpressions), :jm_containsKey, [JR.get(this, :type)]) do
            l_node = JR.call(JR.get(this, :behaviorExpressions), :jm_get, [JR.get(this, :type)])
            l_args = JR.anew(JR.int32(JR.alength(JR.get(this, :parameters)) + 1), nil)
            JR.aset(l_args, 1, p_layer)
            JR.aset(l_args, 2, __MODULE__.jm_p(this, 1))
            l_others = J.ArrayList.jnew()
            (jloop_n234417 = fn jloop_n234417, l_p ->
              if (l_p < JR.alength(JR.get(this, :parameters))) do
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, l_p), l_others])
                JR.aset(l_args, JR.int32(l_p + 1), (if JR.call(l_others, :jm_isEmpty, []), do: __MODULE__.jm_s(this, l_p), else: JR.call(l_others, :jm_get, [0])))
                jloop_n234417.(jloop_n234417, JR.int32(l_p + 1))
              end
            end
            jloop_n234417.(jloop_n234417, 2))
            JR.call(l_node, :jm_processExtensionParams, [l_args, JR.anew(JR.alength(l_args), 0, "I"), JR.anew(JR.alength(l_args), 0, "J"), JR.anew(JR.alength(l_args), 0.0, "F")])
            l_result = JR.call(l_node, :jm_getReturnValue, [])
            if (JR.instance_of(l_result, String) && (JR.alength(JR.get(this, :parameters)) >= 4)) do
                throw({:jreturn, GDInstructionOperands.jm_compare(JR.call((l_result), :jm_compareTo, [__MODULE__.jm_s(this, 3)]), __MODULE__.jm_p(this, 2), 0)})
            end
            if ((JR.instance_of(l_result, Number) && (JR.alength(JR.get(this, :parameters)) >= 4)) && ((((("=" == __MODULE__.jm_p(this, 2)) || ("!=" == __MODULE__.jm_p(this, 2))) || String.starts_with?(__MODULE__.jm_p(this, 2), "<")) || String.starts_with?(__MODULE__.jm_p(this, 2), ">")))) do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.call((l_result), :jm_doubleValue, []), 2)})
            end
            throw({:jreturn, JR.call(true, :jm_equals, [l_result])})
        end
        jswitch = JR.get(this, :type)
        jstart = cond do
            jswitch == "Tween::Exists" or jswitch == "Tween::HasFinished" -> 0
            jswitch == "Tween::IsPlaying" -> 1
            jswitch == "CompareObjectTimer" -> 2
            jswitch == "AnimatableCapability::AnimatableBehavior::Index" -> 3
            jswitch == "OpacityCapability::OpacityBehavior::Value" -> 4
            jswitch == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed4Way" or jswitch == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::IsDirectionPushed8Way" -> 5
            jswitch == "TopDownMovementBehavior::TopDownMovementBehavior::IsMovementAngleAround" -> 6
            jswitch == "TopDownMovementBehavior::IsMoving" -> 7
            jswitch == "Distance" -> 8
            jswitch == "ZOrder" or jswitch == "Plan" -> 9
            jswitch == "TileMap::TilemapJsonFile" -> 10
            jswitch == "TileMap::DisplayMode" -> 11
            jswitch == "TileMap::LayerIndex" -> 12
            jswitch == "Sprite" -> 13
            jswitch == "PathfindingBehavior::PathfindingBehavior::MovementAngleIsAround" -> 14
            jswitch == "PathfindingBehavior::Speed" -> 15
            jswitch == "BehaviorActivated" -> 16
            jswitch == "CharacterMovement::IsMoving" -> 17
            jswitch == "NavMeshPathfinding::DestinationReached" -> 18
            jswitch == "NavMeshPathfinding::PathFound" -> 19
            jswitch == "Physics2::IsSleeping" -> 20
            jswitch == "Physics2::JointFirstObject" -> 21
            jswitch == "PathfindingBehavior::PathFound" -> 22
            jswitch == "ScalableCapability::ScalableBehavior::X" -> 23
            jswitch == "ScalableCapability::ScalableBehavior::Y" -> 24
            jswitch == "ResizableCapability::ResizableBehavior::Width" -> 25
            jswitch == "ResizableCapability::ResizableBehavior::Height" -> 26
            jswitch == "ScaleWidth" -> 27
            jswitch == "BBText::IsWrappingWidth" -> 28
            jswitch == "Video::ToggleRequested" -> 29
            jswitch == "Video::WasPlaying" -> 30
            jswitch == "Video::WasPaused" -> 31
            jswitch == "Video::Play" -> 32
            jswitch == "Video::Pause" -> 33
            jswitch == "Video::Mute" -> 34
            jswitch == "Video::Loop" -> 35
            jswitch == "Video::Volume" -> 36
            jswitch == "Video::CurrentTime" -> 37
            jswitch == "Opacity" or jswitch == "CompareOpacity" or jswitch == "TextObject::Opacity" -> 38
            jswitch == "PosX" -> 39
            jswitch == "PosY" -> 40
            jswitch == "ObjectVariableChildCount" -> 41
            jswitch == "BooleanObjectVariable" -> 42
            jswitch == "ObjectVariableAsBoolean" -> 43
            jswitch == "TextInput::TextInputObject::Focused" -> 44
            jswitch == "CompareObjectText" or jswitch == "TextInput::TextInputObject::Text" -> 45
            jswitch == "TextContainerCapability::TextContainerBehavior::Value" -> 46
            jswitch == "VarObjet" -> 47
            jswitch == "NumberObjectVariable" -> 48
            jswitch == "StringObjectVariable" -> 49
            jswitch == "IsEffectEnabled" -> 50
            jswitch == "Checkbox::Checkbox::IsChecked" -> 51
            jswitch == "PanelSpriteSlider::PanelSpriteSlider::IsBeingDragged" -> 52
            jswitch == "LevelSelector::LevelSelector::IsAnyLevelChosen" -> 53
            jswitch == "TopDownMovementBehavior::XVelocity" -> 54
            jswitch == "TopDownMovementBehavior::YVelocity" -> 55
            jswitch == "Visible" -> 56
            jswitch == "Invisible" -> 57
            jswitch == "Arret" -> 58
            jswitch == "Animation" -> 59
            jswitch == "PlatformBehavior::CanJump" -> 60
            jswitch == "PlatformBehavior::IsJumping" -> 61
            jswitch == "Turret::Turret::IsMoving" -> 62
            jswitch == "PlatformBehavior::IsMoving" -> 63
            jswitch == "PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle" -> 64
            jswitch == "PlatformBehavior::IsFalling" -> 65
            jswitch == "PlatformBehavior::IsOnLadder" -> 66
            jswitch == "PlatformBehavior::IsOnFloor" -> 67
            jswitch == "PanelSpriteButton::PanelSpriteButton::IsClicked" or jswitch == "ButtonStates::ButtonFSM::IsClicked" -> 68
            jswitch == "ObjectTimerPaused" -> 69
            jswitch == "ObjectTimer" -> 70
            jswitch == "ButtonStates::ButtonFSM::IsHovered" -> 71
            jswitch == "PanelSpriteButton::PanelSpriteButton::IsPressed" or jswitch == "ButtonStates::ButtonFSM::IsPressed" -> 72
            jswitch == "FlippableCapability::FlippableBehavior::FlippedX" -> 73
            jswitch == "FlippableCapability::FlippableBehavior::FlippedY" -> 74
            jswitch == "HasNoForces" -> 75
            jswitch == "DraggableBehavior::Dragged" -> 76
            jswitch == "CancellableDraggable::CancellableDraggable::DraggingIsCancelled" -> 77
            jswitch == "DraggableBehavior::Dropped" -> 78
            jswitch == "Physics2::IsStatic" -> 79
            jswitch == "Physics2::LinearVelocityLength" -> 80
            jswitch == "Physics2::CollisionStarted" or jswitch == "Physics2::Collision" -> 81
            jswitch == "CollisionPoint" -> 82
            jswitch == "SpineObject::SpineObject::Animation" -> 83
            jswitch == "AnimatableCapability::AnimatableBehavior::Name" -> 84
            jswitch == "AnimationName" -> 85
            jswitch == "SourisSurObjet" or jswitch == "IsCursorOnObject" -> 86
            jswitch == "AnimatableCapability::AnimatableBehavior::HasAnimationEnded" -> 87
            jswitch == "AnimationEnded" or jswitch == "AnimationEnded2" -> 88
            jswitch == "AngleOfDisplacement" or jswitch == "IsTotalForceAngleAround" -> 89
            true -> 90
        end
        JR.jswitch(fn ->
            if jstart <= 0 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :tweens), :jm_finished, [p_layer, __MODULE__.jm_s(this, 2)])})
            end
            if jstart <= 1 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :tweens), :jm_playing, [p_layer, __MODULE__.jm_s(this, 2)])})
            end
            if jstart <= 2 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.call(JR.get(this, :state), :jm_objectSeconds, [p_layer, __MODULE__.jm_s(this, 1)]), 2)})
            end
            if jstart <= 3 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.get(l_anyType, :animation), 2)})
            end
            if jstart <= 4 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.get(l_anyType, :opacity), 2)})
            end
            if jstart <= 5 do
                if (!(JR.instance_of(l_anyType, SoftJoystickInterface)) || !JR.call(JR.get(this, :state), :jm_pointerDown, [])) do
                    throw({:jreturn, false})
                end
                JR.lset(f, :stick, l_anyType)
                if !JR.call(JR.get(this, :state), :jm_hasPointer, [JR.call(JR.lget(f, :stick), :jm_getId, [])]) do
                    throw({:jreturn, false})
                end
                JR.lset(f, :stickX, (JR.call(JR.lget(f, :stick), :jm_StickForceX, []) * 1.0))
                JR.lset(f, :stickY, (JR.call(JR.lget(f, :stick), :jm_StickForceY, []) * 1.0))
                if (max(abs(JR.lget(f, :stickX)), abs(JR.lget(f, :stickY))) < 0.1) do
                    throw({:jreturn, false})
                end
                if String.ends_with?(JR.get(this, :type), "8Way") do
                    JR.lset(f, :vertical, (if (abs(JR.lget(f, :stickY)) > (0.4142 * abs(JR.lget(f, :stickX)))), do: ((if (JR.lget(f, :stickY) < 0.0), do: "Down", else: "Up")), else: ""))
                    JR.lset(f, :horizontal, (if (abs(JR.lget(f, :stickX)) > (0.4142 * abs(JR.lget(f, :stickY)))), do: ((if (JR.lget(f, :stickX) < 0.0), do: "Left", else: "Right")), else: ""))
                    throw({:jreturn, JR.call((JR.str(JR.lget(f, :vertical)) <> JR.str(JR.lget(f, :horizontal))), :jm_equalsIgnoreCase, [__MODULE__.jm_s(this, 1)])})
                end
                JR.lset(f, :pushed, (if (abs(JR.lget(f, :stickX)) > abs(JR.lget(f, :stickY))), do: ((if (JR.lget(f, :stickX) < 0.0), do: "Left", else: "Right")), else: ((if (JR.lget(f, :stickY) < 0.0), do: "Down", else: "Up"))))
                throw({:jreturn, JR.call(JR.lget(f, :pushed), :jm_equalsIgnoreCase, [__MODULE__.jm_s(this, 1)])})
            end
            if jstart <= 6 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :topDown), :jm_movingAround, [p_layer, __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3)])})
            end
            if jstart <= 7 do
                throw({:jreturn, ((JR.call(JR.get(JR.get(this, :state), :topDown), :jm_moving, [p_layer]) || (JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, []) != 0)) || (JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, []) != 0))})
            end
            if jstart <= 8 do
                JR.lset(f, :distanceTargets, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.lget(f, :distanceTargets)])
                JR.lset(f, :limit, __MODULE__.jm_n(this, 2))
                JR.jforeach(JR.lget(f, :distanceTargets), fn jitem -> JR.lset(f, :otherLayer, jitem) end, fn ->
                    if (((p_layer != JR.lget(f, :otherLayer)) && !JR.call(JR.lget(f, :otherLayer), :jm_isDestroyed, [])) && (JR.hypot(JR.int32(JR.call(JR.get(JR.lget(f, :otherLayer), :gdObject), :jm_CenterX, []) - JR.call(l_anyType, :jm_CenterX, [])), JR.int32(JR.call(JR.get(JR.lget(f, :otherLayer), :gdObject), :jm_CenterY, []) - JR.call(l_anyType, :jm_CenterY, []))) < JR.lget(f, :limit))) do
                        throw({:jreturn, true})
                    end
                end)
                throw({:jreturn, false})
            end
            if jstart <= 9 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.int32(JR.get(l_anyType, :zOrder) - JR.get(l_anyType, :placementDepthBase)), 1)})
            end
            if jstart <= 10 do
                throw({:jreturn, JR.call(JR.get(JR.get(p_layer, :tiledScene), :file), :jm_equals, [__MODULE__.jm_p(this, 1)])})
            end
            if jstart <= 11 do
                throw({:jreturn, JR.call(JR.get(JR.get(p_layer, :tiledScene), :mode), :jm_equals, [__MODULE__.jm_s(this, 1)])})
            end
            if jstart <= 12 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.get(JR.get(p_layer, :tiledScene), :index), 1)})
            end
            if jstart <= 13 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.call(JR.call(p_layer, :jm_getIndexedAnimationInterface, []), :jm_getFrame, []), 1)})
            end
            if jstart <= 14 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :paths), :jm_movingAround, [p_layer, __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3)])})
            end
            if jstart <= 15 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.call(JR.get(JR.get(this, :state), :paths), :jm_speed, [p_layer]), 2)})
            end
            if jstart <= 16 do
                throw({:jreturn, JR.call(JR.get(this, :state), :jm_enabled, [p_layer, __MODULE__.jm_p(this, 1)])})
            end
            if jstart <= 17 do
                throw({:jreturn, (JR.call(JR.get(JR.get(this, :state), :topDown), :jm_moving, [p_layer]) || (JR.call(JR.get(this, :state), :jm_enabled, [p_layer, __MODULE__.jm_p(this, 2)]) && (JR.call(JR.get(JR.get(this, :state), :navigation), :jm_distanceSquared, [p_layer]) > 9)))})
            end
            if jstart <= 18 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :navigation), :jm_reached, [p_layer])})
            end
            if jstart <= 19 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :navigation), :jm_found, [p_layer])})
            end
            if jstart <= 20 do
                throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_sleeping, [p_layer])})
            end
            if jstart <= 21 do
                throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_firstJointBody, [p_layer, JR.int32(JR.d2i(__MODULE__.jm_n(this, 2)))])})
            end
            if jstart <= 22 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :paths), :jm_found, [p_layer])})
            end
            if jstart <= 23 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.get(l_anyType, :scaleX), 2)})
            end
            if jstart <= 24 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.get(l_anyType, :scaleY), 2)})
            end
            if jstart <= 25 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.get(l_anyType, :width), 2)})
            end
            if jstart <= 26 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.get(l_anyType, :height), 2)})
            end
            if jstart <= 27 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.get(l_anyType, :scaleX), 1)})
            end
            if jstart <= 28 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.get(JR.call(p_layer, :jm_textStyle, []), :wrap), 1)})
            end
            if jstart <= 29 do
                (
                    if !JR.call(JR.get(this, :state), :jm_overPointer, [p_layer, JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])]) do
                        throw({:jreturn, JR.call(JR.get(l_anyType, :video), :jm_toggleRequested, [false])})
                    end
                    if JR.call(JR.get(this, :state), :jm_held, ["Space"]) do
                        throw({:jreturn, JR.call(JR.get(l_anyType, :video), :jm_toggleRequested, [true])})
                    end
                    if !JR.call(JR.get(this, :state), :jm_pointerReleased, ["Left"]) do
                        throw({:jreturn, JR.call(JR.get(l_anyType, :video), :jm_toggleRequested, [false])})
                    end
                    JR.lset(f, :videoControls, J.ArrayList.jnew())
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.lget(f, :videoControls)])
                    JR.jforeach(JR.lget(f, :videoControls), fn jitem -> JR.lset(f, :button, jitem) end, fn ->
                        if JR.call(JR.get(this, :state), :jm_clicked, [JR.lget(f, :button)]) do
                            throw({:jreturn, JR.call(JR.get(l_anyType, :video), :jm_toggleRequested, [true])})
                        end
                    end)
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :videoControls)])
                    JR.jforeach(JR.lget(f, :videoControls), fn jitem -> JR.lset(f, :control, jitem) end, fn ->
                        if JR.call(JR.get(this, :state), :jm_clicked, [JR.lget(f, :control)]) do
                            throw({:jreturn, JR.call(JR.get(l_anyType, :video), :jm_toggleRequested, [false])})
                        end
                    end)
                    throw({:jreturn, JR.call(JR.get(l_anyType, :video), :jm_toggleRequested, [JR.call(JR.get(this, :state), :jm_clicked, [p_layer])])})
                )
            end
            if jstart <= 30 do
                throw({:jreturn, JR.call(JR.get(l_anyType, :video), :jm_wasPlaying, [])})
            end
            if jstart <= 31 do
                throw({:jreturn, !JR.call(JR.get(l_anyType, :video), :jm_wasPlaying, [])})
            end
            if jstart <= 32 do
                throw({:jreturn, JR.call(JR.get(l_anyType, :video), :jm_playing, [])})
            end
            if jstart <= 33 do
                throw({:jreturn, !JR.call(JR.get(l_anyType, :video), :jm_playing, [])})
            end
            if jstart <= 34 do
                throw({:jreturn, JR.call(JR.get(l_anyType, :video), :jm_muted, [])})
            end
            if jstart <= 35 do
                throw({:jreturn, JR.call(JR.get(l_anyType, :video), :jm_looping, [])})
            end
            if jstart <= 36 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.call(JR.get(l_anyType, :video), :jm_volume, []), 1)})
            end
            if jstart <= 37 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.call(JR.get(l_anyType, :video), :jm_time, []), 1)})
            end
            if jstart <= 38 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.get(l_anyType, :opacity), 1)})
            end
            if jstart <= 39 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.call(l_anyType, :jm_X, []), 1)})
            end
            if jstart <= 40 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.call(l_anyType, :jm_Y, []), 1)})
            end
            if jstart <= 41 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.call(JR.get(this, :variables), :jm_count, [l_anyType, JR.call(this, :jm_structurePath, [__MODULE__.jm_p(this, 1)])]), 2)})
            end
            if jstart <= 42 do
                JR.lset(f, :booleanPath, (if JR.call(__MODULE__.jm_p(this, 1), :jm_contains, ["["]), do: JR.call(this, :jm_structurePath, [__MODULE__.jm_p(this, 1)]), else: __MODULE__.jm_p(this, 1)))
                throw({:jreturn, (((JR.call(JR.get(this, :variables), :jm_has, [l_anyType, JR.lget(f, :booleanPath)]) && JR.call(true, :jm_equals, [JR.call(JR.get(this, :variables), :jm_get, [l_anyType, JR.lget(f, :booleanPath)])]))) == (__MODULE__.jm_p(this, 2) == "true"))})
            end
            if jstart <= 43 do
                throw({:jreturn, (JR.call(true, :jm_equals, [JR.call(JR.get(this, :variables), :jm_get, [l_anyType, __MODULE__.jm_p(this, 1)])]) == (__MODULE__.jm_p(this, 2) == "true"))})
            end
            if jstart <= 44 do
                throw({:jreturn, JR.call(JR.call(JR.call(p_layer, :jm_getDimensionalBehavior, []), :jm_getAnimationBehavior, []), :jm_hasFocus, [])})
            end
            if jstart <= 45 do
                throw({:jreturn, GDInstructionOperands.jm_compare(JR.call(JR.call(p_layer, :jm_Text, []), :jm_compareTo, [__MODULE__.jm_s(this, 2)]), __MODULE__.jm_p(this, 1), 0)})
            end
            if jstart <= 46 do
                throw({:jreturn, GDInstructionOperands.jm_compare(JR.call(JR.call(p_layer, :jm_Text, []), :jm_compareTo, [__MODULE__.jm_s(this, 3)]), __MODULE__.jm_p(this, 2), 0)})
            end
            if jstart <= 47 do
                if (JR.call(__MODULE__.jm_p(this, 3), :jm_contains, [".Variable("]) || JR.instance_of(JR.call(JR.get(this, :variables), :jm_get, [l_anyType, __MODULE__.jm_p(this, 1)]), String)) do
                    throw({:jreturn, __MODULE__.jm_matches(this, JR.call(this, :jm_numericVariable, [l_anyType, __MODULE__.jm_p(this, 1)]), 2)})
                end
            end
            if jstart <= 48 do
                JR.lset(f, :objectNumber, JR.call(JR.get(this, :variables), :jm_get, [l_anyType, __MODULE__.jm_p(this, 1)]))
                throw({:jreturn, __MODULE__.jm_matches(this, (if JR.instance_of(JR.lget(f, :objectNumber), Number), do: JR.call((JR.lget(f, :objectNumber)), :jm_doubleValue, []), else: 0), 2)})
            end
            if jstart <= 49 do
                JR.lset(f, :value, (if JR.call(JR.get(this, :variables), :jm_has, [l_anyType, __MODULE__.jm_p(this, 1)]), do: JR.call(JR.call(JR.get(this, :variables), :jm_get, [l_anyType, __MODULE__.jm_p(this, 1)]), :jm_toString, []), else: ""))
                throw({:jreturn, GDInstructionOperands.jm_compare(JR.call(JR.lget(f, :value), :jm_compareTo, [__MODULE__.jm_s(this, 3)]), __MODULE__.jm_p(this, 2), 0)})
            end
            if jstart <= 50 do
                JR.lset(f, :effect, __MODULE__.jm_s(this, 1))
                throw({:jreturn, (JR.call(l_anyType, :jm_hasEffect, [JR.lget(f, :effect)]) && !("false" == JR.call(JR.call(JR.get(this, :state), :jm_effects, [p_layer]), :jm_get, [JR.lget(f, :effect)])))})
            end
            if jstart <= 51 do
                throw({:jreturn, JR.call(JR.call(p_layer, :jm_control, []), :jm_checked, [])})
            end
            if jstart <= 52 do
                throw({:jreturn, (JR.call(JR.get(this, :state), :jm_enabled, [p_layer, "PanelSpriteSlider"]) && JR.call(JR.get(this, :state), :jm_pressing, [p_layer]))})
            end
            if jstart <= 53 do
                throw({:jreturn, (JR.get(JR.get(p_layer, :selector), :chosen) > 0)})
            end
            if jstart <= 54 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.call(JR.get(JR.get(this, :state), :topDown), :jm_velocity, [p_layer, true]), 2)})
            end
            if jstart <= 55 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.call(JR.get(JR.get(this, :state), :topDown), :jm_velocity, [p_layer, false]), 2)})
            end
            if jstart <= 56 do
                throw({:jreturn, JR.call(p_layer, :jm_isVisible, [])})
            end
            if jstart <= 57 do
                throw({:jreturn, !JR.call(p_layer, :jm_isVisible, [])})
            end
            if jstart <= 58 do
                throw({:jreturn, (((JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, []) == 0) && (JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, []) == 0)) && (JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityZBasicDecimalP, []), :jm_getUnscaled, []) == 0))})
            end
            if jstart <= 59 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.get(l_anyType, :animation), 1)})
            end
            if jstart <= 60 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_canJump, [p_layer])})
            end
            if jstart <= 61 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_jumping, [p_layer])})
            end
            if jstart <= 62 do
                throw({:jreturn, JR.call(JR.call(JR.get(p_layer, :gdObject), :jm_turret, [__MODULE__.jm_p(this, 1)]), :jm_moving, [])})
            end
            if jstart <= 63 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_moving, [p_layer])})
            end
            if jstart <= 64 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_movingEvenALittle, [p_layer])})
            end
            if jstart <= 65 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_falling, [p_layer])})
            end
            if jstart <= 66 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_onLadder, [p_layer])})
            end
            if jstart <= 67 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_grounded, [p_layer])})
            end
            if jstart <= 68 do
                throw({:jreturn, JR.call(JR.get(this, :state), :jm_clicked, [p_layer])})
            end
            if jstart <= 69 do
                throw({:jreturn, JR.call(JR.get(this, :state), :jm_objectTimerPaused, [p_layer, __MODULE__.jm_s(this, 1)])})
            end
            if jstart <= 70 do
                throw({:jreturn, JR.call(JR.get(this, :state), :jm_objectTimerReached, [p_layer, __MODULE__.jm_s(this, 1), __MODULE__.jm_n(this, 2)])})
            end
            if jstart <= 71 do
                throw({:jreturn, JR.call(JR.get(this, :state), :jm_hovered, [p_layer, JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])])})
            end
            if jstart <= 72 do
                throw({:jreturn, JR.call(JR.get(this, :state), :jm_pressing, [p_layer])})
            end
            if jstart <= 73 do
                throw({:jreturn, (JR.get(l_anyType, :scaleX) < 0.0)})
            end
            if jstart <= 74 do
                throw({:jreturn, (JR.get(l_anyType, :scaleY) < 0.0)})
            end
            if jstart <= 75 do
                throw({:jreturn, (((JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_speed, [p_layer]) == 0.0) && (JR.call(p_layer, :jm_isMovingX, []) == 0)) && (JR.call(p_layer, :jm_isMovingY, []) == 0))})
            end
            if jstart <= 76 do
                throw({:jreturn, JR.call(JR.get(this, :state), :jm_dragging, [p_layer, __MODULE__.jm_p(this, 1)])})
            end
            if jstart <= 77 do
                throw({:jreturn, JR.call(JR.get(this, :state), :jm_dragCancelled, [p_layer])})
            end
            if jstart <= 78 do
                throw({:jreturn, JR.call(JR.get(this, :state), :jm_dropped, [p_layer])})
            end
            if jstart <= 79 do
                throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_stationary, [p_layer])})
            end
            if jstart <= 80 do
                throw({:jreturn, __MODULE__.jm_matches(this, JR.hypot(JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_velocity, [p_layer, true]), JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_velocity, [p_layer, false])), 2)})
            end
            if jstart <= 81 do
                JR.lset(f, :colliders, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :colliders)])
                throw({:jreturn, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_touching, [p_layer, JR.lget(f, :colliders), ("Physics2::CollisionStarted" == JR.get(this, :type))])})
            end
            if jstart <= 82 do
                throw({:jreturn, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_contains, [p_layer, JR.int32(JR.jround(JR.add(__MODULE__.jm_n(this, 1), (JR.get(this, :originX) * abs(JR.get(l_anyType, :scaleX)))))), JR.int32(JR.jround(JR.add(__MODULE__.jm_n(this, 2), (JR.get(this, :originY) * abs(JR.get(l_anyType, :scaleY))))))])})
            end
            if jstart <= 83 do
                throw({:jreturn, GDInstructionOperands.jm_compare(JR.get(l_anyType, :animationMixingDuration), __MODULE__.jm_p(this, 1), JR.f32(__MODULE__.jm_n(this, 2)))})
            end
            if jstart <= 84 do
                throw({:jreturn, GDInstructionOperands.jm_compare(JR.call(JR.call(l_anyType, :jm_getAnimationFromIndex, [JR.get(l_anyType, :animation)]), :jm_compareTo, [__MODULE__.jm_s(this, 3)]), __MODULE__.jm_p(this, 2), 0)})
            end
            if jstart <= 85 do
                throw({:jreturn, (__MODULE__.jm_s(this, 1) == JR.call(l_anyType, :jm_getAnimationFromIndex, [JR.get(l_anyType, :animation)]))})
            end
            if jstart <= 86 do
                throw({:jreturn, JR.call(JR.get(this, :state), :jm_hovered, [p_layer, JR.call(JR.get(this, :util), :jm_MouseX, []), JR.call(JR.get(this, :util), :jm_MouseY, [])])})
            end
            if jstart <= 87 do
                throw({:jreturn, (JR.call(p_layer, :jm_singleFrameEnded, []) || JR.call(p_layer, :jm_hasAnimationEnded, []))})
            end
            if jstart <= 88 do
                throw({:jreturn, JR.call(p_layer, :jm_hasAnimationEnded, [])})
            end
            if jstart <= 89 do
                JR.lset(f, :vx, JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, []))
                JR.lset(f, :vy, JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, []))
                JR.lset(f, :angle, (if (JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_speed, [p_layer]) > 0.0), do: JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_angle, [p_layer]), else: ((:math.atan2(JR.lget(f, :vy), JR.lget(f, :vx))) * (180.0 / :math.pi()))))
                if ("AngleOfDisplacement" == JR.get(this, :type)) do
                    throw({:jreturn, (abs((__MODULE__.jm_n(this, 1) - ((if (JR.lget(f, :angle) < 0.0), do: (JR.lget(f, :angle) + 360.0), else: JR.lget(f, :angle))))) < (__MODULE__.jm_n(this, 2) / 2.0))})
                end
                throw({:jreturn, GDInstruction.jm_around(JR.lget(f, :angle), __MODULE__.jm_n(this, 1), __MODULE__.jm_n(this, 2))})
            end
            if jstart <= 90 do
                throw({:jreturn, __MODULE__.jm_matches(this, GDInstructionOperands.jm_property(l_anyType, JR.get(this, :type)), 1)})
            end
        end)
    end)
  end


  def jm_around(p_angle, p_target, p_tolerance) when is_number(p_angle) and is_number(p_target) and is_number(p_tolerance) do
    p_angle = p_angle * 1.0
    p_target = p_target * 1.0
    p_tolerance = p_tolerance * 1.0
    JR.class_init(__MODULE__)
    (JR.jabs(JR.ieee_remainder((p_angle - p_target), 360)) <= p_tolerance)
  end

  def jm_around(a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_around, [a1, a2, a3])


  def jm_centerPosition(this, p_position, p_size, p_op) when is_integer(p_position) and is_integer(p_size) and is_integer(p_op) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_center = ((p_position * 1.0) + ((p_size * 1.0) * 0.5))
        l_value = __MODULE__.jm_n(this, JR.int32(p_op + 1))
        jswitch = __MODULE__.jm_p(this, p_op)
        cond do
            jswitch == "+" ->
                throw({:jreturn, JR.int32(p_position + JR.int32(JR.d2i(l_value)))})
            jswitch == "-" ->
                throw({:jreturn, JR.int32(p_position - JR.int32(JR.d2i(l_value)))})
            jswitch == "*" ->
                throw({:jreturn, JR.int32(JR.d2i((((l_center * l_value) - ((p_size * 1.0) * 0.5)))))})
            jswitch == "/" ->
                throw({:jreturn, (if (l_value == 0.0), do: p_position, else: JR.int32(JR.d2i(((JR.fdiv(l_center, l_value) - ((p_size * 1.0) * 0.5))))))})
            true ->
                throw({:jreturn, JR.int32(JR.d2i(((l_value - ((p_size * 1.0) * 0.5)))))})
        end
    end)
  end

  def jm_centerPosition(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_centerPosition, [this, a1, a2, a3])


  def jm_reflect(this, p_factory) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 5), JR.get(this, :selection)])
        if JR.call(JR.get(this, :selection), :jm_isEmpty, []) do
            throw({:jreturn, false})
        end
        l_surface = JR.call(JR.call(JR.get(this, :selection), :jm_get, [0]), :jm_getYP, [])
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.get(this, :selection)])
        JR.rput(this, :selected, 0)
        JR.jfor(fn -> (JR.get(this, :selected) < JR.call(JR.get(this, :selection), :jm_size, [])) end, fn -> JR.postinc(this, :selected, 1, :auto) end, fn ->
            l_source = JR.call(JR.get(this, :selection), :jm_get, [JR.get(this, :selected)])
            if JR.call(l_source, :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            if !JR.call(JR.get(JR.get(this, :state), :reflections), :jm_containsKey, [l_source]) do
                JR.call(JR.get(JR.get(this, :state), :reflections), :jm_put, [l_source, J.HashMap.jnew()])
            end
            l_copies = JR.call(JR.get(JR.get(this, :state), :reflections), :jm_get, [l_source])
            l_target = __MODULE__.jm_p(this, 1)
            l_x = JR.call(l_source, :jm_getXP, [])
            l_y = JR.add(((JR.int32(2 * l_surface) - JR.call(l_source, :jm_getYP, [])) - JR.get(JR.get(l_source, :gdObject), :height)), JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))))
            if (!JR.call(l_copies, :jm_containsKey, [l_target]) || JR.call(JR.call(l_copies, :jm_get, [l_target]), :jm_isDestroyed, [])) do
                JR.call(l_copies, :jm_put, [l_target, JR.call(p_factory, :jm_create, [JR.get(this, :state), l_x, l_y, __MODULE__.jm_s(this, 7)])])
            end
            l_mirror = JR.call(l_copies, :jm_get, [l_target])
            if (("yes" == __MODULE__.jm_p(this, 8)) || ("true" == __MODULE__.jm_p(this, 8))) do
                JR.call(l_mirror, :jm_setDestroyed, [true])
                JR.call(l_copies, :jm_remove, [l_target])
                throw(:jcontinue)
            end
            JR.call(l_mirror, :jm_setVisible, [(JR.call(l_source, :jm_isVisible, []) && (l_y >= JR.add(JR.call(l_source, :jm_getYP, []), __MODULE__.jm_n(this, 9))))])
            JR.call(l_mirror, :jm_reflect, [l_source, l_x, l_y, JR.int32(JR.d2i(__MODULE__.jm_n(this, 4)))])
        end)
        throw({:jreturn, true})
    end)
  end


  def jm_bounce(this, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_obstacles = J.ArrayList.jnew()
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), l_obstacles])
        JR.jforeach(l_obstacles, fn jitem -> JR.lset(f, :obstacle, jitem) end, fn ->
            if ((JR.lget(f, :obstacle) == p_layer) || JR.call(JR.lget(f, :obstacle), :jm_isDestroyed, [])) do
                throw(:jcontinue)
            end
            if (JR.get(JR.lget(f, :obstacle), :field) != GDMarchingField.jstatic_EMPTY()) do
                l_shift = JR.anew(2, 0.0, "D")
                if !GDInstruction.jm_fieldContact(JR.get(JR.lget(f, :obstacle), :field), p_layer, l_shift) do
                    throw(:jcontinue)
                end
                JR.lset(f, :horizontal, (JR.aget(l_shift, 0) != 0.0))
                JR.lset(f, :sign, (if (((if JR.lget(f, :horizontal), do: JR.aget(l_shift, 0), else: JR.aget(l_shift, 1))) < 0.0), do: -1, else: 1))
                if JR.lget(f, :horizontal) do
                    JR.lset(f, :value, JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, []))
                    JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_setint, [JR.int32(JR.lget(f, :sign) * JR.int32(JR.int64(abs(JR.lget(f, :value)))))])
                else
                    JR.lset(f, :value, JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, []))
                    JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_setint, [JR.int32(JR.lget(f, :sign) * JR.int32(JR.int64(abs(JR.lget(f, :value)))))])
                end
                JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_reflect, [p_layer, JR.lget(f, :horizontal), JR.lget(f, :sign)])
                JR.call(p_layer, :jm_setPosition, [JR.add(JR.call(p_layer, :jm_getXP, []), JR.int32(JR.d2i(JR.aget(l_shift, 0)))), JR.add(JR.call(p_layer, :jm_getYP, []), JR.int32(JR.d2i(JR.aget(l_shift, 1)))), JR.call(p_layer, :jm_getZP, [])])
                JR.put(JR.get(p_layer, :gdObject), :forceAngle, JR.call(p_layer, :jm_linearVelocityAngle, []))
                JR.call(p_layer, :jm_updateGDObject, [0])
                throw(:jbreak)
            end
            if (((JR.get(JR.get(JR.lget(f, :obstacle), :gdObject), :orbitSurface) && (JR.int32(JR.call(JR.get(p_layer, :gdObject), :jm_Angle, [])) == 0)) && (JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_speed, [p_layer]) > 0.0)) && (JR.get(this, :type) == "Bounce::Bounce::BounceOff")) do
                l_contact = JR.anew(3, 0.0, "D")
                if !GDInstruction.jm_orbitContact(JR.get(JR.lget(f, :obstacle), :gdObject), JR.get(p_layer, :gdObject), l_contact) do
                    throw(:jcontinue)
                end
                JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_reflectNormal, [p_layer, JR.aget(l_contact, 0), JR.aget(l_contact, 1)])
                JR.call(p_layer, :jm_setPosition, [JR.add(JR.call(p_layer, :jm_getXP, []), JR.int32(JR.jround((JR.aget(l_contact, 0) * JR.aget(l_contact, 2))))), JR.add(JR.call(p_layer, :jm_getYP, []), JR.int32(JR.jround((JR.aget(l_contact, 1) * JR.aget(l_contact, 2))))), JR.call(p_layer, :jm_getZP, [])])
                JR.call(p_layer, :jm_updateGDObject, [0])
                throw(:jbreak)
            end
            l_dx = (min(JR.call(p_layer, :jm_getX2, []), JR.call(JR.lget(f, :obstacle), :jm_getX2, [])) - max(JR.call(p_layer, :jm_getXP, []), JR.call(JR.lget(f, :obstacle), :jm_getXP, [])))
            l_dy = (min(JR.call(p_layer, :jm_getY2, []), JR.call(JR.lget(f, :obstacle), :jm_getY2, [])) - max(JR.call(p_layer, :jm_getYP, []), JR.call(JR.lget(f, :obstacle), :jm_getYP, [])))
            if ((l_dx < 0) || (l_dy < 0)) do
                throw(:jcontinue)
            end
            JR.lset(f, :horizontal, (String.ends_with?(JR.get(this, :type), "Horizontally") || ((!String.ends_with?(JR.get(this, :type), "Vertically") && (l_dx < l_dy)))))
            l_x = JR.call(p_layer, :jm_getXP, [])
            l_y = JR.call(p_layer, :jm_getYP, [])
            if JR.lget(f, :horizontal) do
                JR.lset(f, :sign, (if (JR.add(l_x, JR.call(p_layer, :jm_getX2, [])) < JR.add(JR.call(JR.lget(f, :obstacle), :jm_getXP, []), JR.call(JR.lget(f, :obstacle), :jm_getX2, []))), do: -1, else: 1))
                JR.lset(f, :value, JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_getUnscaled, []))
                JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityXBasicDecimalP, []), :jm_setint, [JR.int32(JR.lget(f, :sign) * JR.int32(JR.int64(abs(JR.lget(f, :value)))))])
                JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_reflect, [p_layer, true, JR.lget(f, :sign)])
                JR.call(p_layer, :jm_setPosition, [JR.int32(l_x + JR.int32(JR.lget(f, :sign) * (JR.int32(l_dx + 1)))), l_y, JR.call(p_layer, :jm_getZP, [])])
            else
                JR.lset(f, :sign, (if (JR.add(l_y, JR.call(p_layer, :jm_getY2, [])) < JR.add(JR.call(JR.lget(f, :obstacle), :jm_getYP, []), JR.call(JR.lget(f, :obstacle), :jm_getY2, []))), do: -1, else: 1))
                JR.lset(f, :value, JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_getUnscaled, []))
                JR.call(JR.call(JR.call(p_layer, :jm_getVelocityProperties, []), :jm_getVelocityYBasicDecimalP, []), :jm_setint, [JR.int32(JR.lget(f, :sign) * JR.int32(JR.int64(abs(JR.lget(f, :value)))))])
                JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_reflect, [p_layer, false, JR.lget(f, :sign)])
                JR.call(p_layer, :jm_setPosition, [l_x, JR.int32(l_y + JR.int32(JR.lget(f, :sign) * (JR.int32(l_dy + 1)))), JR.call(p_layer, :jm_getZP, [])])
            end
            JR.put(JR.get(p_layer, :gdObject), :forceAngle, JR.call(p_layer, :jm_linearVelocityAngle, []))
            JR.call(p_layer, :jm_updateGDObject, [0])
            throw(:jbreak)
        end)
    end)
  end


  def jm_speedValue(this, p_current, p_operator) when is_number(p_current) and is_integer(p_operator) do
    p_current = p_current * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_operand = __MODULE__.jm_n(this, JR.int32(p_operator + 1))
        jswitch = __MODULE__.jm_p(this, p_operator)
        cond do
            jswitch == "+" ->
                throw({:jreturn, (p_current + l_operand)})
            jswitch == "-" ->
                throw({:jreturn, (p_current - l_operand)})
            jswitch == "*" ->
                throw({:jreturn, (p_current * l_operand)})
            jswitch == "/" ->
                throw({:jreturn, (if (l_operand == 0.0), do: p_current, else: JR.fdiv(p_current, l_operand))})
            true ->
                throw({:jreturn, l_operand})
        end
    end)
  end

  def jm_speedValue(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_speedValue, [this, a1, a2])


  def jm_spawn(this, p_index, p_picked, p_target) when is_integer(p_index) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.aset(JR.get(this, :spawnTarget), 0, p_target)
        throw({:jreturn, __MODULE__.jm_execute(this, p_index, p_picked)})
    end)
  end

  def jm_spawn(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_spawn, [this, a1, a2, a3])


  def jm_moveStackRange(p_destination, p_height, p_source, p_lower, p_upper) when is_integer(p_height) and is_integer(p_lower) and is_integer(p_upper) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        l_first = max(0, p_lower)
        l_last = min(p_upper, JR.int32(JR.call(p_source, :jm_size, []) - 1))
        if (l_first > l_last) do
            throw({:jreturn, nil})
        end
        l_position = (if (p_height < 0), do: max(0, JR.int32(JR.call(p_destination, :jm_size, []) + p_height)), else: min(p_height, JR.call(p_destination, :jm_size, [])))
        l_moved = J.ArrayList.jnew(JR.call(p_source, :jm_subList, [l_first, JR.int32(l_last + 1)]))
        JR.call(JR.call(p_source, :jm_subList, [l_first, JR.int32(l_last + 1)]), :jm_clear, [])
        JR.call(p_destination, :jm_addAll, [min(l_position, JR.call(p_destination, :jm_size, [])), l_moved])
    end)
  end

  def jm_moveStackRange(a1, a2, a3, a4, a5), do: JR.scall(GDInstructionOperands, :jm_moveStackRange, [a1, a2, a3, a4, a5])


  def jm_change(this, p_layer) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((JR.get(p_layer, :strokeSurface) != GDStrokeSurface.jstatic_EMPTY()) && String.starts_with?(JR.get(this, :type), "PrimitiveDrawing::")) do
            l_surface = JR.get(p_layer, :strokeSurface)
            jswitch = JR.get(this, :type)
            jstart = cond do
                jswitch == "PrimitiveDrawing::Drawer::ClearShapes" -> 0
                jswitch == "PrimitiveDrawing::OutlineColor" or jswitch == "PrimitiveDrawing::FillColor" -> 1
                jswitch == "PrimitiveDrawing::LineV2" -> 2
                jswitch == "PrimitiveDrawing::Circle" -> 3
                true -> 4
            end
            JR.jswitch(fn ->
                if jstart <= 0 do
                    JR.call(l_surface, :jm_clear, [])
                    throw({:jreturn, nil})
                end
                if jstart <= 1 do
                    JR.call(l_surface, :jm_setColor, [GDRichText.jm_rgb(__MODULE__.jm_s(this, 1))])
                    throw({:jreturn, nil})
                end
                if jstart <= 2 do
                    (
                        JR.lset(f, :x, __MODULE__.jm_n(this, 3))
                        JR.lset(f, :y, __MODULE__.jm_n(this, 4))
                        JR.lset(f, :start, ((JR.call(l_surface, :jm_width, []) == 0) && (JR.call(JR.get(this, :state), :jm_pressNumber, []) > 0)))
                        JR.lset(f, :priorX, (if JR.lget(f, :start), do: JR.lget(f, :x), else: __MODULE__.jm_n(this, 1)))
                        JR.lset(f, :priorY, (if JR.lget(f, :start), do: JR.lget(f, :y), else: __MODULE__.jm_n(this, 2)))
                        JR.call(l_surface, :jm_stroke, [(JR.lget(f, :priorX) - JR.call(p_layer, :jm_getXP, [])), (JR.lget(f, :priorY) - JR.call(p_layer, :jm_getYP, [])), (JR.lget(f, :x) - JR.call(p_layer, :jm_getXP, [])), (JR.lget(f, :y) - JR.call(p_layer, :jm_getYP, [])), __MODULE__.jm_n(this, 5)])
                        throw({:jreturn, nil})
                    )
                end
                if jstart <= 3 do
                    JR.lset(f, :centerX, (__MODULE__.jm_n(this, 1) - JR.call(p_layer, :jm_getXP, [])))
                    JR.lset(f, :centerY, (__MODULE__.jm_n(this, 2) - JR.call(p_layer, :jm_getYP, [])))
                    JR.call(l_surface, :jm_stroke, [JR.lget(f, :centerX), JR.lget(f, :centerY), JR.lget(f, :centerX), JR.lget(f, :centerY), (2.0 * __MODULE__.jm_n(this, 3))])
                    throw({:jreturn, nil})
                end
                if jstart <= 4 do
                    throw(:jsbreak)
                end
            end)
        end
        if ((JR.get(this, :fieldCellWidth) > 0) && (JR.get(p_layer, :field) == GDMarchingField.jstatic_EMPTY())) do
            JR.call(p_layer, :jm_initField, [JR.call(JR.get(this, :util), :jm_SceneWindowWidth, []), JR.call(JR.get(this, :util), :jm_SceneWindowHeight, []), JR.get(this, :fieldCellWidth), JR.get(this, :fieldCellHeight)])
            JR.call(JR.get(p_layer, :field), :jm_setInterpolated, [true])
            JR.call(JR.get(p_layer, :field), :jm_setFill, [255, 255, 255, 255])
        end
        if String.starts_with?(JR.get(this, :type), "Flash::Flash") do
            l_kind = JR.substring(JR.get(this, :type), 7, JR.call(JR.get(this, :type), :jm_lastIndexOf, ["::"]))
            l_flash = JR.call(JR.get(this, :state), :jm_flash, [p_layer, __MODULE__.jm_p(this, 1), l_kind, 0.1])
            if String.ends_with?(JR.get(this, :type), "::Stop") do
                JR.call(l_flash, :jm_stop, [p_layer, JR.get(this, :state)])
            else
                if String.ends_with?(JR.get(this, :type), "::SetHalfPeriodTime") do
                JR.call(l_flash, :jm_period, [__MODULE__.jm_adjusted(this, JR.call(l_flash, :jm_period, []), 2)])
            else
                if String.ends_with?(JR.get(this, :type), "::Flash") do
                JR.lset(f, :opacity, (l_kind == "FlashOpacity"))
                JR.call(l_flash, :jm_start, [p_layer, JR.get(this, :state), __MODULE__.jm_n(this, (if JR.lget(f, :opacity), do: 3, else: 2)), (if (l_kind == "FlashColor"), do: JR.call(JR.get(this, :util), :jm_createTint, [GDInstruction.jm_tintColor(__MODULE__.jm_s(this, 3))]), else: JR.get(JR.get(p_layer, :gdObject), :basicColor)), (if JR.lget(f, :opacity), do: __MODULE__.jm_n(this, 4), else: (0 * 1.0)), (if (l_kind == "FlashEffect"), do: __MODULE__.jm_s(this, 3), else: "")])
            end
            end
            end
            throw({:jreturn, nil})
        end
        jswitch = JR.get(this, :type)
        jstart = cond do
            jswitch == "PlayingCard::PlayingCard::SetCardId" -> 0
            jswitch == "GamepadTester::GamepadTester::SetPlayerId" -> 1
            jswitch == "Player::PlayerBehavior::PutBomb" -> 2
            jswitch == "Player::PlayerBehavior::AllowToWalkOnBomb" -> 3
            jswitch == "Player::PlayerBehavior::SeparateFromBomb" -> 4
            jswitch == "ObjectStack::ObjectStack::MoveInto" -> 5
            jswitch == "ObjectStack::ObjectStack::AddOnTop" -> 6
            jswitch == "ObjectStack::ObjectStack::Remove" -> 7
            jswitch == "ObjectStack::ObjectStack::Clear" -> 8
            jswitch == "ObjectStack::ObjectStack::Shuffle" -> 9
            jswitch == "ThreeDFlip::ThreeDFlip::Flip" -> 10
            jswitch == "ThreeDFlip::ThreeDFlip::FlipToSecond" -> 11
            jswitch == "ObjectSpawner::ObjectSpawner::SetSpawnerCapacity" -> 12
            jswitch == "ObjectSpawner::ObjectSpawner::SetSpawnPeriod" -> 13
            jswitch == "ObjectSpawner::ObjectSpawner::SpawnObject" -> 14
            jswitch == "FlipX" -> 15
            jswitch == "FlippableCapability::FlippableBehavior::FlipX" or jswitch == "FlippableCapability::FlippableBehavior::FlipY" -> 16
            jswitch == "MarchingSquares::MarchingSquaresBehavior::ClearField" -> 17
            jswitch == "MarchingSquares::MarchingSquaresBehavior::SetCellWidth" -> 18
            jswitch == "MarchingSquares::MarchingSquaresBehavior::SetCellHeight" -> 19
            jswitch == "MarchingSquares::MarchingSquaresBehavior::SetFillOutside" -> 20
            jswitch == "MarchingSquares::MarchingSquaresBehavior::SetThreshold" -> 21
            jswitch == "MarchingSquares::MarchingSquaresBehavior::MergeField" -> 22
            jswitch == "MarchingSquares::MarchingSquaresBehavior::TransformField" -> 23
            jswitch == "MarchingSquares::MarchingSquaresBehavior::FloodFrom" or jswitch == "MarchingSquares::MarchingSquaresBehavior::UpsidedownFloodFrom" -> 24
            jswitch == "Territory::Territory::Initialize" -> 25
            jswitch == "PathPainter::PathPainter::DrawPathOnField" -> 26
            jswitch == "PathPainter::PathPainter::Abort" or jswitch == "PathPainter::PathPainter::Reset" -> 27
            jswitch == "SpriteToggleSwitch::SpriteToggleSwitch::ToggleChecked" -> 28
            jswitch == "MarchingSquares::MarchingSquaresBehavior::ClampField" -> 29
            jswitch == "MarchingSquares::MarchingSquaresBehavior::SetGridValue" -> 30
            jswitch == "MarchingSquares::MarchingSquaresBehavior::AddHill" -> 31
            jswitch == "MarchingSquares::MarchingSquaresBehavior::AddLine" -> 32
            jswitch == "MarchingSquares::MarchingSquaresBehavior::AddDisk" or jswitch == "MarchingSquares::MarchingSquaresBehavior::MaskDisk" -> 33
            jswitch == "MarchingSquares::MarchingSquaresBehavior::DrawField" -> 34
            jswitch == "MarchingSquares::MarchingSquaresBehavior::UpdateHitboxes" -> 35
            jswitch == "SnapToGrid::SnapObjectToVirtualGrid" -> 36
            jswitch == "PrimitiveDrawing::OutlineOpacity" -> 37
            jswitch == "PrimitiveDrawing::OutlineSize" -> 38
            jswitch == "PrimitiveDrawing::Rectangle" -> 39
            jswitch == "PrimitiveDrawing::FillOpacity" -> 40
            jswitch == "PrimitiveDrawing::OutlineColor" or jswitch == "PrimitiveDrawing::FillColor" or jswitch == "PrimitiveDrawing::LineV2" or jswitch == "PrimitiveDrawing::Line" or jswitch == "PrimitiveDrawing::Circle" -> 41
            jswitch == "Physics2::AddDistanceJoint" or jswitch == "Physics2::AddRevoluteJointBetweenTwoBodies" or jswitch == "Physics2::AddPrismaticJoint" or jswitch == "Physics2::AddPulleyJoint" or jswitch == "Physics2::AddGearJoint" or jswitch == "Physics2::AddWheelJoint" or jswitch == "Physics2::AddWeldJoint" or jswitch == "Physics2::AddRopeJoint" or jswitch == "Physics2::AddFrictionJoint" or jswitch == "Physics2::AddMotorJoint" -> 42
            jswitch == "Physics2::AddMouseJoint" -> 43
            jswitch == "Physics2::AddRevoluteJoint" -> 44
            jswitch == "Physics2::SetFixedRotation" -> 45
            jswitch == "Physics2::SetDynamic" -> 46
            jswitch == "Physics2::SetStatic" -> 47
            jswitch == "Physics2::LinearVelocityX" or jswitch == "Physics2::LinearVelocityY" -> 48
            jswitch == "Physics2::LinearVelocityAngle" -> 49
            jswitch == "Physics2::LinearDamping" -> 50
            jswitch == "Physics2::ApplyForce" -> 51
            jswitch == "Physics2::ApplyPolarImpulse" or jswitch == "Physics2::ApplyPolarForce" -> 52
            jswitch == "Physics2::ApplyTorque" -> 53
            jswitch == "Physics2::ApplyImpulse" -> 54
            jswitch == "Physics2::ApplyImpulseTowardPosition" -> 55
            jswitch == "Physics2::ApplyForceTowardPosition" -> 56
            jswitch == "ActivateBehavior" -> 57
            jswitch == "PanelSpriteButton::PanelSpriteButton::Activate" -> 58
            jswitch == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::ActivateControl" -> 59
            jswitch == "SpriteMultitouchJoystick::SpriteMultitouchJoystick::TeleportAndPress" -> 60
            jswitch == "TileMap::SetAnimationSpeedScale" -> 61
            jswitch == "TileMap::SetDisplayMode" -> 62
            jswitch == "TileMap::SetLayerIndex" -> 63
            jswitch == "TileMap::SetTilemapJsonFile" -> 64
            jswitch == "TopDownMovementBehavior::IgnoreDefaultControls" -> 65
            jswitch == "TopDownMovementBehavior::MaxSpeed" or jswitch == "TopDownMovementBehavior::Deceleration" -> 66
            jswitch == "TopDownMovementBehavior::SimulateLeftKey" -> 67
            jswitch == "TopDownMovementBehavior::SimulateRightKey" -> 68
            jswitch == "TopDownMovementBehavior::SimulateUpKey" -> 69
            jswitch == "TopDownMovementBehavior::SimulateDownKey" -> 70
            jswitch == "TopDownMovementBehavior::SimulateControl" -> 71
            jswitch == "AdvancedJump::HorizontalDash::SimulateDashKey" -> 72
            jswitch == "AdvancedJump::DiveDash::SimulateDiveKey" -> 73
            jswitch == "HedgehogPlatformer::HedgehogCharacter::SimulateLeftKey" -> 74
            jswitch == "HedgehogPlatformer::HedgehogCharacter::SimulateRightKey" -> 75
            jswitch == "HedgehogPlatformer::HedgehogCharacter::SimulateJumpKey" or jswitch == "HedgehogPlatformer::HedgehogCharacterRolling::SimulateSpindashOrJumpKey" -> 76
            jswitch == "PlatformBehavior::SimulateLeftKey" -> 77
            jswitch == "PlatformBehavior::SimulateRightKey" -> 78
            jswitch == "PlatformBehavior::SimulateUpKey" -> 79
            jswitch == "PlatformBehavior::SimulateDownKey" -> 80
            jswitch == "PlatformBehavior::SimulateLadderKey" -> 81
            jswitch == "PlatformBehavior::SimulateJumpKey" -> 82
            jswitch == "Tween::StopTween" -> 83
            jswitch == "Tween::TweenBehavior::AddObjectVariableTween3" -> 84
            jswitch == "Tween::TweenBehavior::AddObjectOpacityTween3" -> 85
            jswitch == "Tween::TweenBehavior::AddObjectOpacityTween2" or jswitch == "Tween::AddObjectOpacityTween" -> 86
            jswitch == "Tween::TweenBehavior::AddObjectScaleTween2" or jswitch == "Tween::AddObjectScaleTween" -> 87
            jswitch == "Tween::AddObjectAngleTween" -> 88
            jswitch == "Tween::TweenBehavior::AddObjectPositionTween2" or jswitch == "Tween::AddObjectPositionTween" -> 89
            jswitch == "Tween::TweenBehavior::AddObjectPositionXTween2" or jswitch == "Tween::TweenBehavior::AddObjectPositionYTween2" -> 90
            jswitch == "Tween::AddObjectPositionXTween" or jswitch == "Tween::AddObjectPositionYTween" -> 91
            jswitch == "SetCenter" or jswitch == "SetCenterX" or jswitch == "SetCenterY" -> 92
            jswitch == "PlatformBehavior::MaxSpeed" -> 93
            jswitch == "SpineObject::SpineObject::SetAnimation" -> 94
            jswitch == "ChangeAnimationSpeedScale" or jswitch == "AnimatableCapability::AnimatableBehavior::SetSpeedScale" -> 95
            jswitch == "Show" or jswitch == "Hide" -> 96
            jswitch == "PauseAnimation" or jswitch == "AnimatableCapability::AnimatableBehavior::PauseAnimation" -> 97
            jswitch == "PlayAnimation" or jswitch == "AnimatableCapability::AnimatableBehavior::PlayAnimation" -> 98
            jswitch == "ChangeSprite" -> 99
            jswitch == "ChangeAnimation" or jswitch == "AnimatableCapability::AnimatableBehavior::SetIndex" -> 100
            jswitch == "AnimatableCapability::AnimatableBehavior::SetName" or jswitch == "SetAnimationName" -> 101
            jswitch == "TextContainerCapability::TextContainerBehavior::SetValue" -> 102
            jswitch == "TextInput::TextInputObject::SetText" or jswitch == "TextObject::String" -> 103
            jswitch == "PlatformBehavior::JumpSpeed" -> 104
            jswitch == "PlatformBehavior::Gravity" -> 105
            jswitch == "PlatformBehavior::MaxFallingSpeed" -> 106
            jswitch == "PlatformBehavior::JumpSustainTime" -> 107
            jswitch == "PlatformerTrajectory::PlatformerEvaluator::SetJumpHeight" -> 108
            jswitch == "PlatformerTrajectory::PlatformerEvaluator::DrawJump" -> 109
            jswitch == "PrimitiveDrawing::Drawer::ClearShapes" -> 110
            jswitch == "PlatformBehavior::SetCanJump" -> 111
            jswitch == "PlatformBehavior::SimulateControl" -> 112
            jswitch == "ChangeLayer" -> 113
            jswitch == "SetXY" or jswitch == "MettreXY" -> 114
            jswitch == "SetX" or jswitch == "SetY" or jswitch == "MettreX" or jswitch == "MettreY" -> 115
            jswitch == "VideoAction::Play" -> 116
            jswitch == "VideoAction::Pause" -> 117
            jswitch == "VideoAction::Mute" -> 118
            jswitch == "VideoAction::Loop" -> 119
            jswitch == "VideoAction::SetVolume" -> 120
            jswitch == "VideoAction::SetTime" -> 121
            jswitch == "ModVarObjet" or jswitch == "SetNumberObjectVariable" -> 122
            jswitch == "Bounce::Bounce::BounceOff" or jswitch == "Bounce::Bounce::BounceOffHorizontally" or jswitch == "Bounce::Bounce::BounceOffVertically" -> 123
            jswitch == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetMaxValue" -> 124
            jswitch == "PanelSpriteContinuousBar::PanelSpriteContinuousBar::SetValue" -> 125
            jswitch == "ResourceBar::ResourceBar::SetValue" -> 126
            jswitch == "AbilityBar::AbilityBar::AddAbility" -> 127
            jswitch == "AbilityBar::AbilityBar::SetLocked" -> 128
            jswitch == "AbilityBar::AbilityBar::SetHighlighted" -> 129
            jswitch == "AbilityBar::AbilityBar::ResetAllCooldowns" -> 130
            jswitch == "ScoreCounter::ScoreCounter::SetScore" -> 131
            jswitch == "PanelSpriteButton::PanelSpriteButton::SetLabelText" -> 132
            jswitch == "TextObject::Text::SetFontSize" -> 133
            jswitch == "TextObject::Scale" -> 134
            jswitch == "TextObject::WrappingWidth" -> 135
            jswitch == "BBText::SetWrappingWidth" -> 136
            jswitch == "BBText::SetColor" -> 137
            jswitch == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusX" or jswitch == "OrbitingObjects::OrbitingObjectEmitter::SetRadiusY" or jswitch == "OrbitingObjects::OrbitingObjectEmitter::SetQuantity" or jswitch == "OrbitingObjects::OrbitingObjectEmitter::SetOrbitAngularSpeed" or jswitch == "OrbitingObjects::OrbitingObjectEmitter::SetSpiningSpeed" or jswitch == "OrbitingObjects::OrbitingObjectEmitter::AnimateOrbitingObjects" -> 138
            jswitch == "ScalableCapability::ScalableBehavior::SetY" or jswitch == "ChangeScaleHeight" -> 139
            jswitch == "ScalableCapability::ScalableBehavior::SetX" or jswitch == "ChangeScaleWidth" -> 140
            jswitch == "ChangeScale" -> 141
            jswitch == "LevelSelector::LevelSelector::SetUnlockedLevelCount" -> 142
            jswitch == "LevelSelector::LevelSelector::SetStarsFromArray" -> 143
            jswitch == "LevelSelector::LevelSelector::GoToPageOfLevel" -> 144
            jswitch == "SetZOrder" or jswitch == "ChangePlan" -> 145
            jswitch == "Health::Health::Hit" -> 146
            jswitch == "Health::Health::SetHealth" -> 147
            jswitch == "Turret::Turret::MoveClockwise" -> 148
            jswitch == "Turret::Turret::MoveCounterClockwise" -> 149
            jswitch == "Turret::Turret::MoveToward" -> 150
            jswitch == "Turret::Turret::SetAimingAngleToward" -> 151
            jswitch == "Turret::Turret::SetAimingAngle" -> 152
            jswitch == "PutAroundObject" -> 153
            jswitch == "PutAroundPosition" -> 154
            jswitch == "MagneticEffect::MagneticEffect::StopAttraction" -> 155
            jswitch == "MagneticEffect::MagneticEffect::Attraction" -> 156
            jswitch == "RectangleMovement::RectangleMovement::ToogleClockwise" -> 157
            jswitch == "RectangleMovement::RectangleMovement::TeleportToCorner" -> 158
            jswitch == "RectangleMovement::RectangleMovement::SetLeft" or jswitch == "RectangleMovement::RectangleMovement::SetRight" or jswitch == "RectangleMovement::RectangleMovement::SetTop" or jswitch == "RectangleMovement::RectangleMovement::SetBottom" or jswitch == "RectangleMovement::RectangleMovement::SetHorizontalEdgeDuration" or jswitch == "RectangleMovement::RectangleMovement::SetVerticalEdgeDuration" -> 159
            jswitch == "CurvedMovement::SpeedPathMovement::SetPath" -> 160
            jswitch == "CurvedMovement::SpeedPathMovement::SetPositionOnPath" -> 161
            jswitch == "CurvedMovement::SpeedPathMovement::AccelarateAt" -> 162
            jswitch == "TourneVers" or jswitch == "AddForceTowardObject" or jswitch == "AddForceVers" -> 163
            jswitch == "AddForceAL" -> 164
            jswitch == "AddForceXY" -> 165
            jswitch == "Delete" -> 166
            jswitch == "PauseObjectTimer" or jswitch == "UnPauseObjectTimer" -> 167
            jswitch == "RemoveObjectTimer" -> 168
            jswitch == "ResetObjectTimer" -> 169
            jswitch == "DrawPathfinding::DrawPathfinding::DrawPathfinding" -> 170
            jswitch == "PathfindingBehavior::MaxSpeed" -> 171
            jswitch == "CharacterMovement::ChooseAnimationDirection" -> 172
            jswitch == "NavMeshPathfinding::MoveTo" -> 173
            jswitch == "PathfindingBehavior::SetDestination" -> 174
            jswitch == "MultitouchJoystick::MultitouchJoystick::ActivateJoystick" -> 175
            jswitch == "RotateTowardAngle" -> 176
            jswitch == "TiledUnitsBar::TiledUnitsBar::SetValue" -> 177
            jswitch == "TiledSpriteObject::XOffset" -> 178
            jswitch == "TiledSpriteObject::YOffset" -> 179
            jswitch == "SeparateFromObjects" -> 180
            jswitch == "AddForceTowardPosition" -> 181
            jswitch == "TourneVersPos" or jswitch == "RotateTowardPosition" -> 182
            jswitch == "SpriteToggleSwitch::SpriteToggleSwitch::SetChecked" -> 183
            jswitch == "DraggablePhysics::DraggablePhysics::SetMouseButton" -> 184
            jswitch == "DraggablePhysics::DraggablePhysics::ReleaseDrag" -> 185
            jswitch == "DraggablePhysics::DraggablePhysics::SetMaxForce" or jswitch == "DraggablePhysics::DraggablePhysics::SetFrequency" or jswitch == "DraggablePhysics::DraggablePhysics::SetDamping" -> 186
            jswitch == "FaceForward::FaceForward::SetRotationSpeed" -> 187
            jswitch == "PanelSpriteSlider::PanelSpriteSlider::SetValue" -> 188
            jswitch == "PanelSpriteSlider::PanelSpriteSlider::Activate" -> 189
            jswitch == "Checkbox::Checkbox::SetChecked" -> 190
            jswitch == "DraggableSliderControl::DraggableSliderControl::SetValue" -> 191
            jswitch == "DraggableSliderControl::DraggableSliderControl::SetValueMax" -> 192
            jswitch == "BitmapText::SetTint" -> 193
            jswitch == "BitmapText::BitmapTextObject::SetText" -> 194
            jswitch == "BehaviorRemapper::RemapForPlatformer::SetCustom" -> 195
            jswitch == "Recolorizer::SpriteRecolorizer::Recolorize" or jswitch == "Recolorizer::PanelSpriteRecolorizer::Recolorize" or jswitch == "Recolorizer::TiledSpriteRecolorizer::Recolorize" -> 196
            jswitch == "Recolorizer::SpriteRecolorizer::ResetColor" or jswitch == "Recolorizer::PanelSpriteRecolorizer::ResetColor" or jswitch == "Recolorizer::TiledSpriteRecolorizer::ResetColor" -> 197
            jswitch == "ChangeColor" -> 198
            jswitch == "ResizableCapability::ResizableBehavior::SetWidth" or jswitch == "ResizableCapability::ResizableBehavior::SetHeight" -> 199
            jswitch == "TiledSpriteObject::Width" -> 200
            jswitch == "OpacityCapability::OpacityBehavior::SetValue" or jswitch == "TiledSpriteObject::SetOpacity" or jswitch == "PanelSpriteButton::PanelSpriteButton::SetOpacity" or jswitch == "BitmapText::BitmapTextObject::SetOpacity" or jswitch == "Opacity" -> 201
            jswitch == "ScalableCapability::ScalableBehavior::SetValue" -> 202
            jswitch == "Rotate" -> 203
            jswitch == "ChangeDirection" or jswitch == "SetAngle" -> 204
            jswitch == "Arreter" or jswitch == "ClearForces" -> 205
            jswitch == "SetStringObjectVariable" -> 206
            jswitch == "CancellableDraggable::CancellableDraggable::CancelLastDragging" or jswitch == "CancellableDraggable::CancellableDraggable::CancelLastDraggingS" -> 207
            jswitch == "Sticker::Sticker::Unstick" -> 208
            jswitch == "Sticker::Sticker::Stick" -> 209
            jswitch == "SetObjectVariableAsBoolean" or jswitch == "SetBooleanObjectVariable" -> 210
            jswitch == "ToggleObjectVariableAsBoolean" -> 211
            jswitch == "PushStringToObjectVariable" -> 212
            jswitch == "ObjectVariableRemoveAt" -> 213
            jswitch == "PushNumberToObjectVariable" -> 214
            true -> 215
        end
        JR.jswitch(fn ->
            if jstart <= 0 do
                JR.call(this, :jm_setCardId, [p_layer, __MODULE__.jm_p(this, 1), __MODULE__.jm_n(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 1 do
                JR.lset(f, :priorId, (if (JR.alength(JR.get(p_layer, :gamepadTester)) == 0), do: 1, else: JR.get(JR.aget(JR.get(p_layer, :gamepadTester), 0), :player)))
                JR.lset(f, :playerId, JR.int32(JR.d2i(__MODULE__.jm_adjusted(this, JR.lget(f, :priorId), 1))))
                JR.rput(p_layer, :gamepadTester, JR.afrom([GDGamepadTester.jnew(JR.get(this, :state), JR.lget(f, :playerId), JR.get(this, :testerControls), JR.get(this, :testerWidth), JR.get(this, :testerHeight), JR.get(this, :testerSceneWidth), JR.get(this, :testerSceneHeight))]))
                JR.call(p_layer, :jm_setTextGeometry, [JR.get(this, :testerWidth), JR.get(this, :testerHeight)])
                throw(:jsbreak)
            end
            if jstart <= 2 do
                __MODULE__.jm_putBomb(this, p_layer)
                throw(:jsbreak)
            end
            if jstart <= 3 do
                __MODULE__.jm_bombContact(this, p_layer, true)
                throw(:jsbreak)
            end
            if jstart <= 4 do
                __MODULE__.jm_bombContact(this, p_layer, false)
                throw(:jsbreak)
            end
            if jstart <= 5 do
                (
                    JR.lset(f, :sources, J.ArrayList.jnew())
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 3), JR.lget(f, :sources)])
                    JR.lset(f, :height, JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))))
                    JR.lset(f, :lower, JR.int32(JR.d2i(__MODULE__.jm_n(this, 5))))
                    JR.lset(f, :upper, JR.int32(JR.d2i(__MODULE__.jm_n(this, 6))))
                    JR.jforeach(JR.lget(f, :sources), fn jitem -> JR.lset(f, :source, jitem) end, fn ->
                        GDInstruction.jm_moveStackRange(JR.call(JR.get(this, :state), :jm_stack, [p_layer]), JR.lget(f, :height), JR.call(JR.get(this, :state), :jm_stack, [JR.lget(f, :source)]), JR.lget(f, :lower), JR.lget(f, :upper))
                    end)
                    throw(:jsbreak)
                )
            end
            if jstart <= 6 do
                JR.lset(f, :additions, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :additions)])
                if (JR.get(this, :newestStackMember) && (JR.call(JR.lget(f, :additions), :jm_size, []) > 1)) do
                    JR.call(JR.call(JR.lget(f, :additions), :jm_subList, [0, JR.int32(JR.call(JR.lget(f, :additions), :jm_size, []) - 1)]), :jm_clear, [])
                end
                JR.lset(f, :stack, JR.call(JR.get(this, :state), :jm_stack, [p_layer]))
                JR.jforeach(JR.lget(f, :additions), fn jitem -> JR.lset(f, :addition, jitem) end, fn ->
                    if !JR.call(JR.lget(f, :stack), :jm_contains, [JR.lget(f, :addition)]) do
                        JR.call(JR.lget(f, :stack), :jm_add, [JR.lget(f, :addition)])
                    end
                end)
                throw(:jsbreak)
            end
            if jstart <= 7 do
                JR.lset(f, :removals, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :removals)])
                JR.call(JR.call(JR.get(this, :state), :jm_stack, [p_layer]), :jm_removeAll, [JR.lget(f, :removals)])
                throw(:jsbreak)
            end
            if jstart <= 8 do
                JR.call(JR.call(JR.get(this, :state), :jm_stack, [p_layer]), :jm_clear, [])
                throw(:jsbreak)
            end
            if jstart <= 9 do
                (
                    JR.lset(f, :cards, JR.call(JR.get(this, :state), :jm_stack, [p_layer]))
                    (jloop_n256067 = fn jloop_n256067, l_i ->
                      if (l_i > 0) do
                        JR.lset(f, :otherIndex, JR.int32(JR.d2i((((1.0 - :rand.uniform()) * ((JR.int32(l_i + 1)) * 1.0))))))
                        JR.lset(f, :card, JR.call(JR.lget(f, :cards), :jm_get, [l_i]))
                        JR.call(JR.lget(f, :cards), :jm_set, [l_i, JR.call(JR.lget(f, :cards), :jm_get, [JR.lget(f, :otherIndex)])])
                        JR.call(JR.lget(f, :cards), :jm_set, [JR.lget(f, :otherIndex), JR.lget(f, :card)])
                        jloop_n256067.(jloop_n256067, JR.int32(l_i - 1))
                      end
                    end
                    jloop_n256067.(jloop_n256067, JR.int32(JR.call(JR.lget(f, :cards), :jm_size, []) - 1)))
                    throw(:jsbreak)
                )
            end
            if jstart <= 10 do
                JR.rput(JR.get(p_layer, :gdObject), :scaleX, -JR.get(JR.get(p_layer, :gdObject), :scaleX))
                throw(:jsbreak)
            end
            if jstart <= 11 do
                JR.call(JR.get(this, :state), :jm_flip, [p_layer, (("yes" == __MODULE__.jm_p(this, 2)) || ("true" == __MODULE__.jm_p(this, 2)))])
                throw(:jsbreak)
            end
            if jstart <= 12 do
                JR.lset(f, :owner, JR.call(JR.get(this, :state), :jm_spawner, [p_layer]))
                JR.put(JR.lget(f, :owner), :capacity, JR.int32(JR.d2i(__MODULE__.jm_adjusted(this, JR.get(JR.lget(f, :owner), :capacity), 2))))
                throw(:jsbreak)
            end
            if jstart <= 13 do
                JR.put(JR.call(JR.get(this, :state), :jm_spawner, [p_layer]), :period, max(0, __MODULE__.jm_n(this, 2)))
                throw(:jsbreak)
            end
            if jstart <= 14 do
                JR.call(JR.call(JR.get(this, :state), :jm_spawner, [p_layer]), :jm_spawn, [JR.get(this, :state), p_layer, JR.aget(JR.get(this, :spawnTarget), 0)])
                throw(:jsbreak)
            end
            if jstart <= 15 do
                JR.lset(f, :legacyFlip, ((("yes" == __MODULE__.jm_p(this, 1)) || ("oui" == __MODULE__.jm_p(this, 1))) || (__MODULE__.jm_p(this, 1) == "true")))
                JR.rput(JR.get(p_layer, :gdObject), :scaleX, (JR.jabs(JR.get(JR.get(p_layer, :gdObject), :scaleX)) * ((if JR.lget(f, :legacyFlip), do: -1, else: 1))))
                throw(:jsbreak)
            end
            if jstart <= 16 do
                JR.lset(f, :flip, ((("yes" == __MODULE__.jm_p(this, 2)) || ("oui" == __MODULE__.jm_p(this, 2))) || (__MODULE__.jm_p(this, 2) == "true")))
                if String.ends_with?(JR.get(this, :type), "FlipY") do
                    JR.rput(JR.get(p_layer, :gdObject), :scaleY, (JR.jabs(JR.get(JR.get(p_layer, :gdObject), :scaleY)) * ((if JR.lget(f, :flip), do: -1, else: 1))))
                else
                    JR.rput(JR.get(p_layer, :gdObject), :scaleX, (JR.jabs(JR.get(JR.get(p_layer, :gdObject), :scaleX)) * ((if JR.lget(f, :flip), do: -1, else: 1))))
                end
                throw(:jsbreak)
            end
            if jstart <= 17 do
                JR.call(JR.get(p_layer, :field), :jm_clear, [])
                throw(:jsbreak)
            end
            if jstart <= 18 do
                JR.call(JR.get(p_layer, :field), :jm_setCellSize, [__MODULE__.jm_n(this, 2), JR.call(JR.get(p_layer, :field), :jm_cellHeight, [])])
                throw(:jsbreak)
            end
            if jstart <= 19 do
                JR.call(JR.get(p_layer, :field), :jm_setCellSize, [JR.call(JR.get(p_layer, :field), :jm_cellWidth, []), __MODULE__.jm_n(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 20 do
                JR.call(JR.get(p_layer, :field), :jm_setFillOutside, [__MODULE__.jm_copySetting(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 21 do
                JR.call(JR.get(p_layer, :field), :jm_setThreshold, [__MODULE__.jm_n(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 22 do
                (
                    JR.lset(f, :fields, J.ArrayList.jnew())
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :fields)])
                    JR.lset(f, :operation, __MODULE__.jm_s(this, 4))
                    JR.jforeach(JR.lget(f, :fields), fn jitem -> JR.lset(f, :field, jitem) end, fn ->
                        if !JR.call(JR.lget(f, :field), :jm_isDestroyed, []) do
                            JR.call(JR.get(p_layer, :field), :jm_merge, [JR.get(JR.lget(f, :field), :field), JR.lget(f, :operation)])
                        end
                    end)
                    throw(:jsbreak)
                )
            end
            if jstart <= 23 do
                JR.call(JR.get(p_layer, :field), :jm_transform, [__MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3)])
                throw(:jsbreak)
            end
            if jstart <= 24 do
                JR.call(JR.get(p_layer, :field), :jm_flood, [__MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5), (if (__MODULE__.jm_p(this, 6) == ""), do: (0 * 1.0), else: __MODULE__.jm_n(this, 6)), String.ends_with?(JR.get(this, :type), "::UpsidedownFloodFrom")])
                throw(:jsbreak)
            end
            if jstart <= 25 do
                JR.call(JR.get(p_layer, :field), :jm_initializeTerritory, [19])
                throw(:jsbreak)
            end
            if jstart <= 26 do
                (
                    if !JR.call(JR.get(JR.get(this, :state), :fieldPaths), :jm_containsKey, [p_layer]) do
                        throw(:jsbreak)
                    end
                    JR.lset(f, :fields, J.ArrayList.jnew())
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :fields)])
                    JR.jforeach(JR.lget(f, :fields), fn jitem -> JR.lset(f, :field, jitem) end, fn ->
                        if !JR.call(JR.lget(f, :field), :jm_isDestroyed, []) do
                            JR.call(JR.call(JR.get(JR.get(this, :state), :fieldPaths), :jm_get, [p_layer]), :jm_deposit, [JR.get(JR.lget(f, :field), :field)])
                        end
                    end)
                    throw(:jsbreak)
                )
            end
            if jstart <= 27 do
                (
                    if !JR.call(JR.get(JR.get(this, :state), :fieldPaths), :jm_containsKey, [p_layer]) do
                        throw(:jsbreak)
                    end
                    JR.lset(f, :path, JR.call(JR.get(JR.get(this, :state), :fieldPaths), :jm_get, [p_layer]))
                    JR.lset(f, :cursorX, JR.call(this, :jm_number, ["CursorX()"]))
                    JR.lset(f, :cursorY, JR.call(this, :jm_number, ["CursorY()"]))
                    JR.call(JR.lget(f, :path), :jm_reset, [(String.ends_with?(JR.get(this, :type), "::Reset") && JR.call(JR.get(this, :state), :jm_pointerDown, ["Left"])), JR.lget(f, :cursorX), JR.lget(f, :cursorY)])
                    JR.call(JR.lget(f, :path), :jm_display, [p_layer, JR.lget(f, :cursorX), JR.lget(f, :cursorY)])
                    throw(:jsbreak)
                )
            end
            if jstart <= 28 do
                JR.call(JR.get(this, :state), :jm_setSwitch, [p_layer, !JR.call(JR.get(this, :state), :jm_checked, [p_layer])])
                throw(:jsbreak)
            end
            if jstart <= 29 do
                JR.call(JR.get(p_layer, :field), :jm_clamp, [__MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3)])
                throw(:jsbreak)
            end
            if jstart <= 30 do
                JR.call(JR.get(p_layer, :field), :jm_setGridValue, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))), JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))), __MODULE__.jm_n(this, 4)])
                throw(:jsbreak)
            end
            if jstart <= 31 do
                JR.call(JR.get(p_layer, :field), :jm_hill, [__MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5), __MODULE__.jm_n(this, 6), __MODULE__.jm_n(this, 7), __MODULE__.jm_s(this, 8)])
                throw(:jsbreak)
            end
            if jstart <= 32 do
                JR.call(JR.get(p_layer, :field), :jm_stroke, [__MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5), __MODULE__.jm_n(this, 6), __MODULE__.jm_n(this, 7), false])
                throw(:jsbreak)
            end
            if jstart <= 33 do
                JR.lset(f, :diskX, __MODULE__.jm_n(this, 2))
                JR.lset(f, :diskY, __MODULE__.jm_n(this, 3))
                JR.call(JR.get(p_layer, :field), :jm_stroke, [JR.lget(f, :diskX), JR.lget(f, :diskY), JR.lget(f, :diskX), JR.lget(f, :diskY), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5), String.ends_with?(JR.get(this, :type), "MaskDisk"), (String.ends_with?(JR.get(this, :type), "AddDisk") && ("Addition" == __MODULE__.jm_s(this, 6)))])
                throw(:jsbreak)
            end
            if jstart <= 34 do
                JR.call(JR.get(p_layer, :field), :jm_draw, [])
                throw(:jsbreak)
            end
            if jstart <= 35 do
                JR.call(JR.get(p_layer, :field), :jm_updateHitboxes, [])
                throw(:jsbreak)
            end
            if jstart <= 36 do
                (
                    JR.lset(f, :cellWidth, __MODULE__.jm_n(this, 2))
                    JR.lset(f, :cellHeight, __MODULE__.jm_n(this, 3))
                    if ((JR.lget(f, :cellWidth) <= 0.0) || (JR.lget(f, :cellHeight) <= 0.0)) do
                        throw(:jsbreak)
                    end
                    JR.lset(f, :offsetX, __MODULE__.jm_n(this, 4))
                    JR.lset(f, :offsetY, __MODULE__.jm_n(this, 5))
                    JR.lset(f, :x, JR.int32(JR.jround(((JR.lget(f, :cellWidth) * :math.floor((JR.fdiv((((JR.call(JR.get(p_layer, :gdObject), :jm_X, []) * 1.0) - JR.lget(f, :offsetX))), JR.lget(f, :cellWidth)) + 0.5))) + JR.lget(f, :offsetX)))))
                    JR.lset(f, :y, JR.int32(JR.jround(((JR.lget(f, :cellHeight) * :math.floor((JR.fdiv((((JR.call(JR.get(p_layer, :gdObject), :jm_Y, []) * 1.0) - JR.lget(f, :offsetY))), JR.lget(f, :cellHeight)) + 0.5))) + JR.lget(f, :offsetY)))))
                    JR.call(p_layer, :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(p_layer, :jm_getZP, [])])
                    JR.call(p_layer, :jm_updateGDObject, [0])
                    throw(:jsbreak)
                )
            end
            if jstart <= 37 do
                if JR.instance_of(JR.get(p_layer, :primitiveDrawing), GDPrimitiveDrawing) do
                    JR.lset(f, :outline, JR.get(p_layer, :primitiveDrawing))
                    JR.put(JR.lget(f, :outline), :outlineOpacity, max(0, min(255, JR.int32(JR.d2i(__MODULE__.jm_adjusted(this, JR.get(JR.lget(f, :outline), :outlineOpacity), 1))))))
                end
                throw(:jsbreak)
            end
            if jstart <= 38 do
                if (JR.get(this, :drawingStyle) && JR.instance_of(JR.get(p_layer, :primitiveDrawing), GDPrimitiveDrawing)) do
                    JR.lset(f, :outlines, JR.get(p_layer, :primitiveDrawing))
                    JR.put(JR.lget(f, :outlines), :outlineSize, max(0, JR.int32(JR.d2i(__MODULE__.jm_adjusted(this, JR.get(JR.lget(f, :outlines), :outlineSize), 1)))))
                    throw(:jsbreak)
                end
                JR.put(JR.call(p_layer, :jm_control, []), :thickness, max(0, JR.int32(JR.jround(__MODULE__.jm_adjusted(this, JR.get(JR.call(p_layer, :jm_control, []), :thickness), 1)))))
                throw(:jsbreak)
            end
            if jstart <= 39 do
                if (JR.get(this, :drawingStyle) && JR.instance_of(JR.get(p_layer, :primitiveDrawing), GDPrimitiveDrawing)) do
                    JR.lset(f, :rectangles, JR.get(p_layer, :primitiveDrawing))
                    JR.lset(f, :ox, (if JR.get(JR.lget(f, :rectangles), :absolute), do: JR.call(p_layer, :jm_getXP, []), else: 0))
                    JR.lset(f, :oy, (if JR.get(JR.lget(f, :rectangles), :absolute), do: JR.call(p_layer, :jm_getYP, []), else: 0))
                    JR.call(JR.lget(f, :rectangles), :jm_rectangle, [JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))) - JR.lget(f, :ox)), JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))) - JR.lget(f, :oy)), JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))) - JR.lget(f, :ox)), JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 4))) - JR.lget(f, :oy))])
                    throw(:jsbreak)
                end
                JR.call(JR.get(this, :state), :jm_addViewControl, [p_layer])
                JR.lset(f, :absolute, (JR.instance_of(JR.get(p_layer, :primitiveDrawing), GDPrimitiveDrawing) && JR.get((JR.get(p_layer, :primitiveDrawing)), :absolute)))
                JR.lset(f, :shiftX, (if JR.lget(f, :absolute), do: JR.call(p_layer, :jm_getXP, []), else: 0))
                JR.lset(f, :shiftY, (if JR.lget(f, :absolute), do: JR.call(p_layer, :jm_getYP, []), else: 0))
                JR.call(JR.call(p_layer, :jm_control, []), :jm_rectangle, [JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))) - JR.lget(f, :shiftX)), JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))) - JR.lget(f, :shiftY)), JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))) - JR.lget(f, :shiftX)), JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 4))) - JR.lget(f, :shiftY)), JR.get(JR.call(p_layer, :jm_control, []), :outline)])
                throw(:jsbreak)
            end
            if jstart <= 40 do
                if (JR.get(p_layer, :field) != GDMarchingField.jstatic_EMPTY()) do
                    JR.call(JR.get(p_layer, :field), :jm_setFillOpacity, [JR.int32(JR.d2i(__MODULE__.jm_adjusted(this, JR.call(JR.get(p_layer, :field), :jm_fillOpacity, []), 1)))])
                end
                if JR.instance_of(JR.get(p_layer, :primitiveDrawing), GDPrimitiveDrawing) do
                    JR.lset(f, :painter, JR.get(p_layer, :primitiveDrawing))
                    JR.put(JR.lget(f, :painter), :fillOpacity, max(0, min(255, JR.int32(JR.d2i(__MODULE__.jm_adjusted(this, JR.get(JR.lget(f, :painter), :fillOpacity), 1))))))
                end
                throw(:jsbreak)
            end
            if jstart <= 41 do
                if ((JR.get(p_layer, :field) != GDMarchingField.jstatic_EMPTY()) && (JR.get(this, :type) == "PrimitiveDrawing::FillColor")) do
                    JR.call(JR.get(p_layer, :field), :jm_setFillColor, [GDRichText.jm_rgb(__MODULE__.jm_s(this, 1))])
                    throw(:jsbreak)
                end
                if JR.instance_of(JR.get(p_layer, :primitiveDrawing), GDPrimitiveDrawing) do
                    JR.lset(f, :drawing, JR.get(p_layer, :primitiveDrawing))
                    if String.ends_with?(JR.get(this, :type), "Color") do
                        JR.lset(f, :rgb, __MODULE__.jm_s(this, 1))
                        JR.call(JR.lget(f, :drawing), :jm_color, [String.ends_with?(JR.get(this, :type), "FillColor"), (if (";;" == JR.lget(f, :rgb)), do: 0, else: GDRichText.jm_rgb(JR.lget(f, :rgb)))])
                    else
                        JR.lset(f, :originX, (if JR.get(JR.lget(f, :drawing), :absolute), do: JR.call(p_layer, :jm_getXP, []), else: 0))
                        JR.lset(f, :originY, (if JR.get(JR.lget(f, :drawing), :absolute), do: JR.call(p_layer, :jm_getYP, []), else: 0))
                        JR.lset(f, :circle, String.ends_with?(JR.get(this, :type), "Circle"))
                        JR.call(JR.lget(f, :drawing), :jm_draw, [JR.lget(f, :circle), JR.int32(JR.int32(JR.jround(__MODULE__.jm_n(this, 1))) - JR.lget(f, :originX)), JR.int32(JR.int32(JR.jround(__MODULE__.jm_n(this, 2))) - JR.lget(f, :originY)), (if JR.lget(f, :circle), do: 0, else: JR.int32(JR.int32(JR.jround(__MODULE__.jm_n(this, 3))) - JR.lget(f, :originX))), (if JR.lget(f, :circle), do: 0, else: JR.int32(JR.int32(JR.jround(__MODULE__.jm_n(this, 4))) - JR.lget(f, :originY))), JR.int32(JR.jround(__MODULE__.jm_n(this, (if JR.lget(f, :circle), do: 3, else: 5))))])
                    end
                end
                throw(:jsbreak)
            end
            if jstart <= 42 do
                JR.lset(f, :jointId, 0)
                if ("Physics2::AddGearJoint" == JR.get(this, :type)) do
                    JR.lset(f, :jointId, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_gear, [this]))
                else
                    JR.lset(f, :partners, J.ArrayList.jnew())
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, (if ("Physics2::AddMotorJoint" == JR.get(this, :type)), do: 2, else: 4)), JR.lget(f, :partners)])
                    if JR.call(JR.lget(f, :partners), :jm_isEmpty, []) do
                        throw(:jsbreak)
                    end
                    JR.lset(f, :jointId, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_connect, [JR.get(this, :type), p_layer, JR.call(this, :jm_sourceLayer, [JR.lget(f, :partners)]), this]))
                end
                JR.lset(f, :output, __MODULE__.jm_p(this, JR.int32(JR.alength(JR.get(this, :parameters)) - 1)))
                if ((JR.lget(f, :jointId) > 0) && !(JR.lget(f, :output) == "")) do
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), JR.lget(f, :output), JR.lget(f, :jointId)])
                end
                throw(:jsbreak)
            end
            if jstart <= 43 do
                JR.lset(f, :handle, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_mouse, [p_layer, __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3), (if (__MODULE__.jm_p(this, 4) == ""), do: (500 * 1.0), else: __MODULE__.jm_n(this, 4)), (if (__MODULE__.jm_p(this, 5) == ""), do: (10 * 1.0), else: __MODULE__.jm_n(this, 5)), (if (__MODULE__.jm_p(this, 6) == ""), do: (1 * 1.0), else: __MODULE__.jm_n(this, 6))]))
                if !(__MODULE__.jm_p(this, 7) == "") do
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), __MODULE__.jm_p(this, 7), JR.lget(f, :handle)])
                end
                throw(:jsbreak)
            end
            if jstart <= 44 do
                if !JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_ready, []) do
                    JR.call(JR.get(this, :state), :jm_afterSeconds, [0, GDInstruction_Anon_change_1.jnew(this)])
                    throw(:jsbreak)
                end
                JR.lset(f, :joint, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_pivot, [p_layer, __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3), ("yes" == __MODULE__.jm_p(this, 4)), __MODULE__.jm_n(this, 5), __MODULE__.jm_n(this, 6), __MODULE__.jm_n(this, 7), ("yes" == __MODULE__.jm_p(this, 8)), __MODULE__.jm_n(this, 9), __MODULE__.jm_n(this, 10)]))
                if !(__MODULE__.jm_p(this, 11) == "") do
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), __MODULE__.jm_p(this, 11), JR.lget(f, :joint)])
                end
                throw(:jsbreak)
            end
            if jstart <= 45 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_fixedRotation, [p_layer, (("yes" == __MODULE__.jm_p(this, 2)) || (__MODULE__.jm_p(this, 2) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 46 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_dynamic, [p_layer])
                throw(:jsbreak)
            end
            if jstart <= 47 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_stationaryMode, [p_layer])
                throw(:jsbreak)
            end
            if jstart <= 48 do
                JR.lset(f, :physics, JR.call(JR.get(this, :state), :jm_physics, []))
                JR.lset(f, :velocityX, String.ends_with?(JR.get(this, :type), "X"))
                JR.lset(f, :v, __MODULE__.jm_speedValue(this, JR.call(JR.lget(f, :physics), :jm_velocity, [p_layer, JR.lget(f, :velocityX)]), 2))
                JR.call(JR.lget(f, :physics), :jm_velocity, [p_layer, (if JR.lget(f, :velocityX), do: JR.lget(f, :v), else: JR.call(JR.lget(f, :physics), :jm_velocity, [p_layer, true])), (if JR.lget(f, :velocityX), do: JR.call(JR.lget(f, :physics), :jm_velocity, [p_layer, false]), else: JR.lget(f, :v))])
                throw(:jsbreak)
            end
            if jstart <= 49 do
                JR.lset(f, :radians, ((__MODULE__.jm_n(this, 2)) * (:math.pi() / 180.0)))
                JR.lset(f, :velocity, __MODULE__.jm_n(this, 3))
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_velocity, [p_layer, (JR.lget(f, :velocity) * :math.cos(JR.lget(f, :radians))), (JR.lget(f, :velocity) * :math.sin(JR.lget(f, :radians)))])
                throw(:jsbreak)
            end
            if jstart <= 50 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_damping, [p_layer, __MODULE__.jm_speedValue(this, JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_damping, [p_layer]), 2)])
                throw(:jsbreak)
            end
            if jstart <= 51 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_forceAt, [p_layer, __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5)])
                throw(:jsbreak)
            end
            if jstart <= 52 do
                JR.lset(f, :forceAngleRadians, ((__MODULE__.jm_n(this, 2)) * (:math.pi() / 180.0)))
                JR.lset(f, :magnitude, __MODULE__.jm_n(this, 3))
                if (JR.get(this, :type) == "Physics2::ApplyPolarImpulse") do
                    JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_impulseAt, [p_layer, (:math.cos(JR.lget(f, :forceAngleRadians)) * JR.lget(f, :magnitude)), (:math.sin(JR.lget(f, :forceAngleRadians)) * JR.lget(f, :magnitude)), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5)])
                else
                    JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_forceAt, [p_layer, (:math.cos(JR.lget(f, :forceAngleRadians)) * JR.lget(f, :magnitude)), (:math.sin(JR.lget(f, :forceAngleRadians)) * JR.lget(f, :magnitude)), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5)])
                end
                throw(:jsbreak)
            end
            if jstart <= 53 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_torque, [p_layer, __MODULE__.jm_n(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 54 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_impulseAt, [p_layer, __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5)])
                throw(:jsbreak)
            end
            if jstart <= 55 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_impulseToward, [p_layer, __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5), __MODULE__.jm_n(this, 6)])
                throw(:jsbreak)
            end
            if jstart <= 56 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_force, [p_layer, __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_n(this, 5), __MODULE__.jm_n(this, 6)])
                throw(:jsbreak)
            end
            if jstart <= 57 do
                JR.lset(f, :enabled, ((("yes" == __MODULE__.jm_p(this, 2)) || ("oui" == __MODULE__.jm_p(this, 2))) || (__MODULE__.jm_p(this, 2) == "true")))
                if ("PlatformerObject" == __MODULE__.jm_p(this, 1)) do
                    JR.call(JR.get(JR.get(this, :state), :platforms), :jm_active, [p_layer, JR.lget(f, :enabled)])
                else
                    JR.call(JR.get(this, :state), :jm_enableBehavior, [p_layer, __MODULE__.jm_p(this, 1), JR.lget(f, :enabled)])
                end
                throw(:jsbreak)
            end
            if jstart <= 58 do
                JR.call(JR.get(this, :state), :jm_enableBehavior, [p_layer, "ButtonFSM", ((("yes" == __MODULE__.jm_p(this, 1)) || ("oui" == __MODULE__.jm_p(this, 1))) || (__MODULE__.jm_p(this, 1) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 59 do
                JR.call(JR.get(this, :state), :jm_enableBehavior, [p_layer, "Joystick", (("yes" == __MODULE__.jm_p(this, 1)) || (__MODULE__.jm_p(this, 1) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 60 do
                if (JR.instance_of(JR.get(p_layer, :gdObject), SoftJoystickInterface) && (JR.call(JR.get(this, :state), :jm_startedTouches, []) > 0)) do
                    JR.lset(f, :id, JR.call(JR.get(this, :state), :jm_startedId, [0]))
                    JR.call((JR.get(p_layer, :gdObject)), :jm_setId, [JR.lget(f, :id)])
                    JR.call(p_layer, :jm_setPosition, [(JR.call(JR.get(this, :state), :jm_touchCoordinate, [JR.lget(f, :id), true]) - JR.divide(JR.get(JR.get(p_layer, :gdObject), :width), 2)), (JR.call(JR.get(this, :state), :jm_touchCoordinate, [JR.lget(f, :id), false]) - JR.divide(JR.get(JR.get(p_layer, :gdObject), :height), 2)), JR.call(p_layer, :jm_getZP, [])])
                    JR.call(p_layer, :jm_updateGDObject, [0])
                    JR.call(JR.get(this, :state), :jm_enableBehavior, [p_layer, "Joystick", true])
                end
                throw(:jsbreak)
            end
            if jstart <= 61 do
                JR.put(JR.get(p_layer, :tiledScene), :speed, __MODULE__.jm_adjusted(this, JR.get(JR.get(p_layer, :tiledScene), :speed), 1))
                throw(:jsbreak)
            end
            if jstart <= 62 do
                JR.rput(JR.get(p_layer, :tiledScene), :mode, __MODULE__.jm_s(this, 1))
                throw(:jsbreak)
            end
            if jstart <= 63 do
                JR.put(JR.get(p_layer, :tiledScene), :index, JR.int32(JR.d2i(__MODULE__.jm_adjusted(this, JR.get(JR.get(p_layer, :tiledScene), :index), 1))))
                throw(:jsbreak)
            end
            if jstart <= 64 do
                JR.rput(JR.get(p_layer, :tiledScene), :file, __MODULE__.jm_p(this, 1))
                throw(:jsbreak)
            end
            if jstart <= 65 do
                JR.call(JR.get(JR.get(this, :state), :topDown), :jm_ignoreDefaultControls, [p_layer, (("yes" == __MODULE__.jm_p(this, 2)) || JR.call("true", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 2)]))])
                throw(:jsbreak)
            end
            if jstart <= 66 do
                JR.lset(f, :speedSetting, String.ends_with?(JR.get(this, :type), "::MaxSpeed"))
                JR.lset(f, :motionSetting, JR.call(JR.get(JR.get(this, :state), :topDown), :jm_setting, [p_layer, JR.lget(f, :speedSetting), JR.get(this, :initialMotionSetting)]))
                JR.call(JR.get(JR.get(this, :state), :topDown), :jm_configure, [p_layer, JR.lget(f, :speedSetting), __MODULE__.jm_adjusted(this, JR.lget(f, :motionSetting), 2)])
                throw(:jsbreak)
            end
            if jstart <= 67 do
                JR.call(JR.get(JR.get(this, :state), :topDown), :jm_control, [p_layer, "Left"])
                throw(:jsbreak)
            end
            if jstart <= 68 do
                JR.call(JR.get(JR.get(this, :state), :topDown), :jm_control, [p_layer, "Right"])
                throw(:jsbreak)
            end
            if jstart <= 69 do
                JR.call(JR.get(JR.get(this, :state), :topDown), :jm_control, [p_layer, "Up"])
                throw(:jsbreak)
            end
            if jstart <= 70 do
                JR.call(JR.get(JR.get(this, :state), :topDown), :jm_control, [p_layer, "Down"])
                throw(:jsbreak)
            end
            if jstart <= 71 do
                JR.call(JR.get(JR.get(this, :state), :topDown), :jm_control, [p_layer, __MODULE__.jm_s(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 72 do
                if JR.call(JR.get(this, :state), :jm_enabled, [p_layer, __MODULE__.jm_p(this, 1)]) do
                    JR.call(JR.get(JR.get(this, :state), :platforms), :jm_dash, [p_layer])
                end
                throw(:jsbreak)
            end
            if jstart <= 73 do
                if JR.call(JR.get(this, :state), :jm_enabled, [p_layer, __MODULE__.jm_p(this, 1)]) do
                    JR.call(JR.get(JR.get(this, :state), :platforms), :jm_dive, [p_layer])
                end
                throw(:jsbreak)
            end
            if jstart <= 74 do
                JR.call(JR.get(JR.get(this, :state), :hedgehog), :jm_control, [p_layer, "Left"])
                throw(:jsbreak)
            end
            if jstart <= 75 do
                JR.call(JR.get(JR.get(this, :state), :hedgehog), :jm_control, [p_layer, "Right"])
                throw(:jsbreak)
            end
            if jstart <= 76 do
                JR.call(JR.get(JR.get(this, :state), :hedgehog), :jm_control, [p_layer, "Jump"])
                throw(:jsbreak)
            end
            if jstart <= 77 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_control, [p_layer, "Left"])
                throw(:jsbreak)
            end
            if jstart <= 78 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_control, [p_layer, "Right"])
                throw(:jsbreak)
            end
            if jstart <= 79 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_control, [p_layer, "Up"])
                throw(:jsbreak)
            end
            if jstart <= 80 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_control, [p_layer, "Down"])
                throw(:jsbreak)
            end
            if jstart <= 81 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_control, [p_layer, "Ladder"])
                throw(:jsbreak)
            end
            if jstart <= 82 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_control, [p_layer, "Jump"])
                throw(:jsbreak)
            end
            if jstart <= 83 do
                JR.call(JR.get(JR.get(this, :state), :tweens), :jm_stop, [p_layer, __MODULE__.jm_s(this, 2), (("yes" == __MODULE__.jm_p(this, 3)) || (__MODULE__.jm_p(this, 3) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 84 do
                JR.call(JR.get(JR.get(this, :state), :tweens), :jm_startVariable, [p_layer, __MODULE__.jm_s(this, 2), JR.call(this, :jm_structurePath, [__MODULE__.jm_p(this, 3)]), JR.get(this, :variables), __MODULE__.jm_n(this, 4), __MODULE__.jm_s(this, 5), JR.call(JR.get(this, :state), :jm_sceneTime, []), JR.d2l(((1000.0 * __MODULE__.jm_n(this, 6)))), (("yes" == __MODULE__.jm_p(this, 7)) || (__MODULE__.jm_p(this, 7) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 85 do
                JR.call(JR.get(JR.get(this, :state), :tweens), :jm_startOpacity, [p_layer, __MODULE__.jm_s(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_s(this, 5), JR.call(JR.get(this, :state), :jm_sceneTime, []), JR.d2l(((1000.0 * __MODULE__.jm_n(this, 6)))), (("yes" == __MODULE__.jm_p(this, 7)) || (__MODULE__.jm_p(this, 7) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 86 do
                JR.call(JR.get(JR.get(this, :state), :tweens), :jm_startOpacity, [p_layer, __MODULE__.jm_s(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_s(this, 4), JR.call(JR.get(this, :state), :jm_sceneTime, []), JR.d2l(((__MODULE__.jm_n(this, 5) * (((if String.ends_with?(JR.get(this, :type), "Tween2"), do: 1000, else: 1)) * 1.0)))), ((("yes" == __MODULE__.jm_p(this, 6)) || ("oui" == __MODULE__.jm_p(this, 6))) || (__MODULE__.jm_p(this, 6) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 87 do
                JR.call(JR.get(JR.get(this, :state), :tweens), :jm_startScale, [p_layer, __MODULE__.jm_s(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_s(this, 5), JR.call(JR.get(this, :state), :jm_sceneTime, []), JR.jround((__MODULE__.jm_n(this, 6) * (((if String.ends_with?(JR.get(this, :type), "Tween2"), do: 1000, else: 1)) * 1.0))), ((("yes" == __MODULE__.jm_p(this, 7)) || ("oui" == __MODULE__.jm_p(this, 7))) || (__MODULE__.jm_p(this, 7) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 88 do
                JR.call(JR.get(JR.get(this, :state), :tweens), :jm_startAngle, [p_layer, __MODULE__.jm_s(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_s(this, 4), JR.call(JR.get(this, :state), :jm_sceneTime, []), JR.d2l(__MODULE__.jm_n(this, 5)), (("yes" == __MODULE__.jm_p(this, 6)) || ("oui" == __MODULE__.jm_p(this, 6)))])
                throw(:jsbreak)
            end
            if jstart <= 89 do
                JR.call(JR.get(JR.get(this, :state), :tweens), :jm_startPosition, [p_layer, __MODULE__.jm_s(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4), __MODULE__.jm_s(this, 5), JR.call(JR.get(this, :state), :jm_sceneTime, []), JR.d2l(((__MODULE__.jm_n(this, 6) * (((if String.ends_with?(JR.get(this, :type), "Tween2"), do: 1000, else: 1)) * 1.0)))), (("yes" == __MODULE__.jm_p(this, 7)) || ("oui" == __MODULE__.jm_p(this, 7)))])
                throw(:jsbreak)
            end
            if jstart <= 90 do
                JR.call(JR.get(JR.get(this, :state), :tweens), :jm_start, [p_layer, __MODULE__.jm_s(this, 2), String.ends_with?(JR.get(this, :type), "XTween2"), __MODULE__.jm_n(this, 3), __MODULE__.jm_s(this, 4), JR.call(JR.get(this, :state), :jm_sceneTime, []), JR.d2l(((__MODULE__.jm_n(this, 5) * 1000.0))), ((("yes" == __MODULE__.jm_p(this, 6)) || ("oui" == __MODULE__.jm_p(this, 6))) || (__MODULE__.jm_p(this, 6) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 91 do
                JR.call(JR.get(JR.get(this, :state), :tweens), :jm_start, [p_layer, __MODULE__.jm_s(this, 2), String.ends_with?(JR.get(this, :type), "XTween"), __MODULE__.jm_n(this, 3), __MODULE__.jm_s(this, 4), JR.call(JR.get(this, :state), :jm_sceneTime, []), JR.d2l(__MODULE__.jm_n(this, 5)), (("yes" == __MODULE__.jm_p(this, 6)) || ("oui" == __MODULE__.jm_p(this, 6)))])
                throw(:jsbreak)
            end
            if jstart <= 92 do
                JR.lset(f, :x, (if (JR.get(this, :type) == "SetCenterY"), do: JR.call(p_layer, :jm_getXP, []), else: __MODULE__.jm_centerPosition(this, JR.call(p_layer, :jm_getXP, []), JR.get(JR.get(p_layer, :gdObject), :width), 1)))
                JR.lset(f, :y, (if (JR.get(this, :type) == "SetCenterX"), do: JR.call(p_layer, :jm_getYP, []), else: __MODULE__.jm_centerPosition(this, JR.call(p_layer, :jm_getYP, []), JR.get(JR.get(p_layer, :gdObject), :height), (if (JR.get(this, :type) == "SetCenter"), do: 3, else: 1))))
                JR.call(p_layer, :jm_setPosition, [JR.lget(f, :x), JR.lget(f, :y), JR.call(p_layer, :jm_getZP, [])])
                JR.call(p_layer, :jm_updateGDObject, [0])
                throw(:jsbreak)
            end
            if jstart <= 93 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_setMaximumSpeed, [p_layer, __MODULE__.jm_speedValue(this, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_maximumSpeed, [p_layer]), 2)])
                throw(:jsbreak)
            end
            if jstart <= 94 do
                JR.lset(f, :duration, JR.f32(__MODULE__.jm_adjusted(this, JR.get(JR.get(p_layer, :gdObject), :animationMixingDuration), 1)))
                if J.Float.jm_isFinite(JR.lget(f, :duration)) do
                    JR.put(JR.get(p_layer, :gdObject), :animationMixingDuration, max(0.0, JR.lget(f, :duration)))
                end
                throw(:jsbreak)
            end
            if jstart <= 95 do
                JR.rput(JR.get(p_layer, :gdObject), :timeScale, JR.f32(__MODULE__.jm_speedValue(this, JR.get(JR.get(p_layer, :gdObject), :timeScale), (if ("ChangeAnimationSpeedScale" == JR.get(this, :type)), do: 1, else: 2))))
                throw(:jsbreak)
            end
            if jstart <= 96 do
                JR.call(p_layer, :jm_setVisible, [(JR.get(this, :type) == "Show")])
                throw(:jsbreak)
            end
            if jstart <= 97 do
                JR.call(p_layer, :jm_pauseAnimation, [])
                throw(:jsbreak)
            end
            if jstart <= 98 do
                JR.put(p_layer, :animationPaused, false)
                throw(:jsbreak)
            end
            if jstart <= 99 do
                JR.call(p_layer, :jm_changeFrame, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 2)))])
                throw(:jsbreak)
            end
            if jstart <= 100 do
                JR.lset(f, :animationOperand, (if ("ChangeAnimation" == JR.get(this, :type)), do: 2, else: 3))
                if (("=" == __MODULE__.jm_p(this, JR.int32(JR.lget(f, :animationOperand) - 1))) && String.starts_with?(__MODULE__.jm_p(this, JR.lget(f, :animationOperand)), "\"")) do
                    if JR.call(JR.get(p_layer, :gdObject), :jm_setAnimation, [JR.call(JR.get(p_layer, :gdObject), :jm_getAnimation, [__MODULE__.jm_s(this, JR.lget(f, :animationOperand))])]) do
                        JR.call(p_layer, :jm_resetAnimation, [])
                    end
                    throw(:jsbreak)
                end
                JR.lset(f, :oldAnimation, JR.get(JR.get(p_layer, :gdObject), :animation))
                JR.lset(f, :change, JR.int32(JR.d2i(__MODULE__.jm_n(this, JR.lget(f, :animationOperand)))))
                JR.lset(f, :nextAnimation, 0)
                jswitch = __MODULE__.jm_p(this, JR.int32(JR.lget(f, :animationOperand) - 1))
                cond do
                    jswitch == "+" ->
                        JR.lset(f, :nextAnimation, JR.int32(JR.lget(f, :oldAnimation) + JR.lget(f, :change)))
                        nil
                    jswitch == "-" ->
                        JR.lset(f, :nextAnimation, JR.int32(JR.lget(f, :oldAnimation) - JR.lget(f, :change)))
                        nil
                    jswitch == "*" ->
                        JR.lset(f, :nextAnimation, JR.int32(JR.lget(f, :oldAnimation) * JR.lget(f, :change)))
                        nil
                    jswitch == "/" ->
                        if (JR.lget(f, :change) == 0) do
                            throw({:jreturn, nil})
                        end
                        JR.lset(f, :nextAnimation, JR.idiv(JR.lget(f, :oldAnimation), JR.lget(f, :change)))
                        nil
                    true ->
                        JR.lset(f, :nextAnimation, JR.lget(f, :change))
                end
                if JR.call(JR.get(p_layer, :gdObject), :jm_setAnimationByIndex, [JR.lget(f, :nextAnimation)]) do
                    JR.call(p_layer, :jm_resetAnimation, [])
                end
                throw(:jsbreak)
            end
            if jstart <= 101 do
                JR.lset(f, :nameIndex, (if (JR.get(this, :type) == "SetAnimationName"), do: 1, else: 3))
                if JR.call(JR.get(p_layer, :gdObject), :jm_setAnimation, [JR.call(JR.get(p_layer, :gdObject), :jm_getAnimation, [__MODULE__.jm_s(this, JR.lget(f, :nameIndex))])]) do
                    JR.call(p_layer, :jm_resetAnimation, [])
                end
                throw(:jsbreak)
            end
            if jstart <= 102 do
                JR.call(p_layer, :jm_setText, [__MODULE__.jm_s(this, 3)])
                throw(:jsbreak)
            end
            if jstart <= 103 do
                JR.call(p_layer, :jm_setText, [(if ("+" == __MODULE__.jm_p(this, 1)), do: JR.str(JR.call(p_layer, :jm_Text, [])) <> JR.str(__MODULE__.jm_s(this, 2)), else: __MODULE__.jm_s(this, 2))])
                throw(:jsbreak)
            end
            if jstart <= 104 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_jumpSpeed, [p_layer, __MODULE__.jm_adjusted(this, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_jumpSpeed, [p_layer]), 2)])
                throw(:jsbreak)
            end
            if jstart <= 105 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_gravity, [p_layer, __MODULE__.jm_adjusted(this, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_gravity, [p_layer]), 2)])
                throw(:jsbreak)
            end
            if jstart <= 106 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_maxFall, [p_layer, __MODULE__.jm_adjusted(this, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_maxFall, [p_layer]), 2)])
                throw(:jsbreak)
            end
            if jstart <= 107 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_sustain, [p_layer, __MODULE__.jm_adjusted(this, JR.call(JR.get(JR.get(this, :state), :platforms), :jm_sustain, [p_layer]), 2)])
                throw(:jsbreak)
            end
            if jstart <= 108 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_jumpHeight, [p_layer, __MODULE__.jm_n(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 109 do
                (
                    JR.lset(f, :jumpPainters, J.ArrayList.jnew())
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :jumpPainters)])
                    JR.jforeach(JR.lget(f, :jumpPainters), fn jitem -> JR.lset(f, :jumpPainter, jitem) end, fn ->
                        if JR.instance_of(JR.get(JR.lget(f, :jumpPainter), :primitiveDrawing), GDPrimitiveDrawing) do
                            JR.call(JR.get(JR.get(this, :state), :platforms), :jm_drawJump, [p_layer, JR.get(JR.lget(f, :jumpPainter), :primitiveDrawing)])
                        end
                    end)
                    throw(:jsbreak)
                )
            end
            if jstart <= 110 do
                if JR.instance_of(JR.get(p_layer, :primitiveDrawing), GDPrimitiveDrawing) do
                    JR.call((JR.get(p_layer, :primitiveDrawing)), :jm_clearShapes, [])
                end
                throw(:jsbreak)
            end
            if jstart <= 111 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_allowJump, [p_layer])
                throw(:jsbreak)
            end
            if jstart <= 112 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_control, [p_layer, __MODULE__.jm_s(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 113 do
                (
                    JR.lset(f, :destination, __MODULE__.jm_s(this, 1))
                    JR.lset(f, :anyType, JR.get(p_layer, :gdObject))
                    if (JR.lget(f, :destination) == JR.get(JR.lget(f, :anyType), :gdLayerName)) do
                        throw(:jsbreak)
                    end
                    JR.lset(f, :offset, JR.call(JR.get(this, :state), :jm_layerDepthOffset, [JR.lget(f, :destination)]))
                    JR.rput(JR.lget(f, :anyType), :gdLayerName, JR.lget(f, :destination))
                    if ((JR.lget(f, :offset) > 200) || (JR.get(JR.lget(f, :anyType), :placementDepthBase) > 200)) do
                        JR.lset(f, :logical, JR.int32(JR.get(JR.lget(f, :anyType), :zOrder) - JR.get(JR.lget(f, :anyType), :placementDepthBase)))
                        JR.put(JR.lget(f, :anyType), :placementDepthBase, JR.lget(f, :offset))
                        JR.put(JR.lget(f, :anyType), :zOrder, JR.int32(JR.lget(f, :logical) + JR.lget(f, :offset)))
                        if (JR.call(p_layer, :jm_getZP, []) != JR.get(JR.lget(f, :anyType), :zOrder)) do
                            JR.call(p_layer, :jm_setPosition, [JR.call(p_layer, :jm_getXP, []), JR.call(p_layer, :jm_getYP, []), JR.get(JR.lget(f, :anyType), :zOrder)])
                            JR.call(JR.get(this, :state), :jm_updateDepth, [p_layer])
                        end
                    end
                    throw(:jsbreak)
                )
            end
            if jstart <= 114 do
                if (("+" == __MODULE__.jm_p(this, 1)) && ("+" == __MODULE__.jm_p(this, 3))) do
                    JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_moveBy, [p_layer, __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 4), JR.get(JR.get(JR.get(this, :util), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    throw(:jsbreak)
                end
                JR.lset(f, :nextX, JR.int32(JR.d2i(((__MODULE__.jm_n(this, 2) * (((if ("*" == __MODULE__.jm_p(this, 1)), do: JR.call(JR.get(p_layer, :gdObject), :jm_X, []), else: 1)) * 1.0))))))
                JR.lset(f, :nextY, JR.int32(JR.d2i(((__MODULE__.jm_n(this, 4) * (((if ("*" == __MODULE__.jm_p(this, 3)), do: JR.call(JR.get(p_layer, :gdObject), :jm_Y, []), else: 1)) * 1.0))))))
                JR.call(JR.get(p_layer, :gdObject), :jm_setX, [JR.lget(f, :nextX)])
                JR.call(JR.get(p_layer, :gdObject), :jm_setY, [JR.lget(f, :nextY)])
                JR.call(p_layer, :jm_updatePosition, [])
                throw(:jsbreak)
            end
            if jstart <= 115 do
                JR.lset(f, :horizontal, ((JR.get(this, :type) == "MettreX") || (JR.get(this, :type) == "SetX")))
                JR.lset(f, :current, (if JR.lget(f, :horizontal), do: JR.call(JR.get(p_layer, :gdObject), :jm_X, []), else: JR.call(JR.get(p_layer, :gdObject), :jm_Y, [])))
                JR.lset(f, :operand, __MODULE__.jm_n(this, 2))
                JR.lset(f, :result, 0)
                jswitch = __MODULE__.jm_p(this, 1)
                cond do
                    jswitch == "=" or jswitch == "" ->
                        JR.lset(f, :result, JR.int32(JR.d2i(JR.lget(f, :operand))))
                        nil
                    jswitch == "+" ->
                        JR.lset(f, :result, JR.int32(JR.d2i((((JR.lget(f, :current) * 1.0) + JR.lget(f, :operand))))))
                        nil
                    jswitch == "-" ->
                        JR.lset(f, :result, JR.int32(JR.d2i((((JR.lget(f, :current) * 1.0) - JR.lget(f, :operand))))))
                        nil
                    jswitch == "*" ->
                        JR.lset(f, :result, JR.int32(JR.d2i((((JR.lget(f, :current) * 1.0) * JR.lget(f, :operand))))))
                        nil
                    jswitch == "/" ->
                        if (JR.lget(f, :operand) == 0.0) do
                            throw({:jreturn, nil})
                        end
                        JR.lset(f, :result, JR.int32(JR.d2i((JR.fdiv((JR.lget(f, :current) * 1.0), JR.lget(f, :operand))))))
                        nil
                    true ->
                        throw({:jexception, JR.exception("IllegalArgumentException", __MODULE__.jm_p(this, 1))})
                end
                if JR.lget(f, :horizontal) do
                    JR.call(JR.get(p_layer, :gdObject), :jm_setX, [JR.lget(f, :result)])
                else
                    JR.call(JR.get(p_layer, :gdObject), :jm_setY, [JR.lget(f, :result)])
                end
                JR.call(p_layer, :jm_updatePosition, [])
                throw(:jsbreak)
            end
            if jstart <= 116 do
                JR.call(JR.get(JR.get(p_layer, :gdObject), :video), :jm_play, [])
                throw(:jsbreak)
            end
            if jstart <= 117 do
                JR.call(JR.get(JR.get(p_layer, :gdObject), :video), :jm_pause, [])
                throw(:jsbreak)
            end
            if jstart <= 118 do
                JR.call(JR.get(JR.get(p_layer, :gdObject), :video), :jm_mute, [(JR.call("yes", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 1)]) || JR.call("true", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 1)]))])
                throw(:jsbreak)
            end
            if jstart <= 119 do
                JR.call(JR.get(JR.get(p_layer, :gdObject), :video), :jm_loop, [(JR.call("yes", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 1)]) || JR.call("true", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 1)]))])
                throw(:jsbreak)
            end
            if jstart <= 120 do
                JR.call(JR.get(JR.get(p_layer, :gdObject), :video), :jm_volume, [__MODULE__.jm_adjusted(this, JR.call(JR.get(JR.get(p_layer, :gdObject), :video), :jm_volume, []), 1)])
                throw(:jsbreak)
            end
            if jstart <= 121 do
                JR.call(JR.get(JR.get(p_layer, :gdObject), :video), :jm_seek, [__MODULE__.jm_adjusted(this, JR.call(JR.get(JR.get(p_layer, :gdObject), :video), :jm_time, []), 1)])
                throw(:jsbreak)
            end
            if jstart <= 122 do
                JR.lset(f, :field, (if JR.call(__MODULE__.jm_p(this, 1), :jm_contains, ["["]), do: JR.call(this, :jm_structurePath, [__MODULE__.jm_p(this, 1)]), else: __MODULE__.jm_p(this, 1)))
                JR.lset(f, :number, __MODULE__.jm_n(this, 3))
                JR.lset(f, :priorNumber, (if (("=" == __MODULE__.jm_p(this, 2)) || !JR.call(JR.get(this, :variables), :jm_has, [JR.get(p_layer, :gdObject), JR.lget(f, :field)])), do: 0, else: JR.call((JR.call(JR.get(this, :variables), :jm_get, [JR.get(p_layer, :gdObject), JR.lget(f, :field)])), :jm_doubleValue, [])))
                JR.lset(f, :updated, 0.0)
                jswitch = __MODULE__.jm_p(this, 2)
                cond do
                    jswitch == "+" ->
                        JR.lset(f, :updated, (JR.lget(f, :priorNumber) + JR.lget(f, :number)))
                        nil
                    jswitch == "-" ->
                        JR.lset(f, :updated, (JR.lget(f, :priorNumber) - JR.lget(f, :number)))
                        nil
                    jswitch == "*" ->
                        JR.lset(f, :updated, (JR.lget(f, :priorNumber) * JR.lget(f, :number)))
                        nil
                    jswitch == "/" ->
                        if (JR.lget(f, :number) == 0.0) do
                            throw({:jreturn, nil})
                        end
                        JR.lset(f, :updated, JR.fdiv(JR.lget(f, :priorNumber), JR.lget(f, :number)))
                        nil
                    true ->
                        JR.lset(f, :updated, JR.lget(f, :number))
                end
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_layer, :gdObject), JR.lget(f, :field), JR.lget(f, :updated)])
                throw(:jsbreak)
            end
            if jstart <= 123 do
                __MODULE__.jm_bounce(this, p_layer)
                throw(:jsbreak)
            end
            if jstart <= 124 do
                JR.call(JR.call(p_layer, :jm_control, []), :jm_setMaximum, [__MODULE__.jm_adjusted(this, JR.call(JR.call(p_layer, :jm_control, []), :jm_maximum, []), 1)])
                throw(:jsbreak)
            end
            if jstart <= 125 do
                if JR.call(JR.get(p_layer, :viewControl), :jm_isMeter, []) do
                    JR.call(JR.call(p_layer, :jm_control, []), :jm_setValue, [__MODULE__.jm_adjusted(this, JR.call(JR.call(p_layer, :jm_control, []), :jm_value, []), 1)])
                    throw(:jsbreak)
                end
                JR.call(p_layer, :jm_setBarValue, [__MODULE__.jm_adjusted(this, JR.call(p_layer, :jm_barValue, []), 1)])
                throw(:jsbreak)
            end
            if jstart <= 126 do
                JR.call(p_layer, :jm_setBarValue, [__MODULE__.jm_adjusted(this, JR.call(p_layer, :jm_barValue, []), 1)])
                throw(:jsbreak)
            end
            if jstart <= 127 do
                JR.call(JR.get(p_layer, :abilities), :jm_add, [__MODULE__.jm_s(this, 1), __MODULE__.jm_s(this, 2), __MODULE__.jm_s(this, 3), __MODULE__.jm_s(this, 4), __MODULE__.jm_n(this, 5), JR.int32(JR.d2i(__MODULE__.jm_n(this, 6)))])
                throw(:jsbreak)
            end
            if jstart <= 128 do
                JR.call(JR.get(p_layer, :abilities), :jm_lock, [__MODULE__.jm_s(this, 1), ((("yes" == __MODULE__.jm_p(this, 2)) || ("oui" == __MODULE__.jm_p(this, 2))) || (__MODULE__.jm_p(this, 2) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 129 do
                JR.call(JR.get(p_layer, :abilities), :jm_highlight, [__MODULE__.jm_s(this, 1), ((("yes" == __MODULE__.jm_p(this, 2)) || ("oui" == __MODULE__.jm_p(this, 2))) || (__MODULE__.jm_p(this, 2) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 130 do
                JR.call(JR.get(p_layer, :abilities), :jm_reset, [])
                throw(:jsbreak)
            end
            if jstart <= 131 do
                JR.call(p_layer, :jm_setScore, [__MODULE__.jm_adjusted(this, JR.call(p_layer, :jm_score, []), 1)])
                throw(:jsbreak)
            end
            if jstart <= 132 do
                if JR.call(JR.get(p_layer, :gdObject), :jm_setAnimation, [JR.call(JR.get(p_layer, :gdObject), :jm_getAnimation, [__MODULE__.jm_s(this, 1)])]) do
                    JR.call(p_layer, :jm_resetAnimation, [])
                end
                throw(:jsbreak)
            end
            if jstart <= 133 do
                JR.put(JR.call(p_layer, :jm_textStyle, []), :fontPixels, __MODULE__.jm_adjusted(this, JR.get(JR.call(p_layer, :jm_textStyle, []), :fontPixels), 1))
                JR.call(JR.call(p_layer, :jm_textStyle, []), :jm_refreshDimensions, [])
                throw(:jsbreak)
            end
            if jstart <= 134 do
                JR.put(JR.call(p_layer, :jm_textStyle, []), :fontScale, abs(__MODULE__.jm_adjusted(this, JR.get(JR.call(p_layer, :jm_textStyle, []), :fontScale), 1)))
                JR.call(JR.call(p_layer, :jm_textStyle, []), :jm_refreshDimensions, [])
                throw(:jsbreak)
            end
            if jstart <= 135 do
                JR.put(JR.call(p_layer, :jm_textStyle, []), :naturalWrap, __MODULE__.jm_adjusted(this, JR.get(JR.call(p_layer, :jm_textStyle, []), :naturalWrap), 1))
                JR.call(JR.call(p_layer, :jm_textStyle, []), :jm_refreshDimensions, [])
                throw(:jsbreak)
            end
            if jstart <= 136 do
                JR.put(JR.call(p_layer, :jm_textStyle, []), :wrap, max(0, JR.int32(JR.d2i(__MODULE__.jm_adjusted(this, JR.get(JR.call(p_layer, :jm_textStyle, []), :wrap), 1)))))
                throw(:jsbreak)
            end
            if jstart <= 137 do
                JR.rput(JR.call(p_layer, :jm_textStyle, []), :color, GDRichText.jm_rgb(__MODULE__.jm_s(this, 1)))
                throw(:jsbreak)
            end
            if jstart <= 138 do
                __MODULE__.jm_orbit(this, p_layer)
                throw(:jsbreak)
            end
            if jstart <= 139 do
                JR.rput(JR.get(p_layer, :gdObject), :scaleY, JR.f32(max(0, __MODULE__.jm_adjusted(this, JR.get(JR.get(p_layer, :gdObject), :scaleY), (if (JR.get(this, :type) == "ChangeScaleHeight"), do: 1, else: 2)))))
                JR.call(p_layer, :jm_setScalable, [])
                JR.call(p_layer, :jm_updateGDObject, [0])
                JR.call(p_layer, :jm_updateSize, [])
                throw(:jsbreak)
            end
            if jstart <= 140 do
                JR.call(p_layer, :jm_setScaleWidth, [JR.f32(max(0, __MODULE__.jm_adjusted(this, JR.get(JR.get(p_layer, :gdObject), :scaleX), (if (JR.get(this, :type) == "ChangeScaleWidth"), do: 1, else: 2))))])
                throw(:jsbreak)
            end
            if jstart <= 141 do
                JR.lset(f, :scaleValue, JR.f32(__MODULE__.jm_n(this, 2)))
                JR.rput(JR.get(p_layer, :gdObject), :scaleX, JR.lget(f, :scaleValue))
                JR.rput(JR.get(p_layer, :gdObject), :scaleY, JR.lget(f, :scaleValue))
                JR.call(p_layer, :jm_updateSize, [])
                throw(:jsbreak)
            end
            if jstart <= 142 do
                JR.put(JR.get(p_layer, :selector), :unlocked, JR.int32(JR.d2i(__MODULE__.jm_adjusted(this, JR.get(JR.get(p_layer, :selector), :unlocked), 1))))
                throw(:jsbreak)
            end
            if jstart <= 143 do
                JR.lset(f, :starPath, JR.call(this, :jm_structurePath, [__MODULE__.jm_p(this, 1)]))
                JR.lset(f, :stars, JR.call(JR.get(this, :variables), :jm_get, [JR.call(this, :jm_owner, [JR.lget(f, :starPath)]), JR.lget(f, :starPath)]))
                if JR.instance_of(JR.lget(f, :stars), JArray) do
                    JR.call(JR.get(p_layer, :selector), :jm_setStars, [JR.lget(f, :stars)])
                end
                throw(:jsbreak)
            end
            if jstart <= 144 do
                JR.call(JR.get(p_layer, :selector), :jm_goToLevel, [JR.int32(JR.d2i(__MODULE__.jm_n(this, 1)))])
                throw(:jsbreak)
            end
            if jstart <= 145 do
                JR.lset(f, :operandZ, __MODULE__.jm_n(this, 2))
                JR.put(JR.get(p_layer, :gdObject), :zOrder, JR.int32(JR.d2i(((if ("+" == __MODULE__.jm_p(this, 1)), do: ((JR.get(JR.get(p_layer, :gdObject), :zOrder) * 1.0) + JR.lget(f, :operandZ)), else: (if ("-" == __MODULE__.jm_p(this, 1)), do: ((JR.get(JR.get(p_layer, :gdObject), :zOrder) * 1.0) - JR.lget(f, :operandZ)), else: JR.lget(f, :operandZ)))))))
                if ("=" == __MODULE__.jm_p(this, 1)) do
                    JR.put(JR.get(p_layer, :gdObject), :zOrder, JR.int32(JR.get(JR.get(p_layer, :gdObject), :zOrder) + JR.get(JR.get(p_layer, :gdObject), :placementDepthBase)))
                end
                if (JR.call(p_layer, :jm_getZP, []) != JR.get(JR.get(p_layer, :gdObject), :zOrder)) do
                    JR.call(p_layer, :jm_moveDXYZ, [0, 0, (JR.get(JR.get(p_layer, :gdObject), :zOrder) - JR.call(p_layer, :jm_getZP, []))])
                    JR.call(JR.get(this, :state), :jm_updateDepth, [p_layer])
                end
                throw(:jsbreak)
            end
            if jstart <= 146 do
                JR.lset(f, :hitArgs, JR.afrom([JR.get(this, :healthDefaults), p_layer, __MODULE__.jm_p(this, 1), __MODULE__.jm_n(this, 2), __MODULE__.jm_p(this, 3), __MODULE__.jm_p(this, 4)]))
                JR.call(JR.call(JR.get(this, :behaviorExpressions), :jm_get, [JR.get(this, :type)]), :jm_processExtensionParams, [JR.lget(f, :hitArgs), JR.anew(6, 0, "I"), JR.anew(6, 0, "J"), JR.anew(6, 0.0, "F")])
                throw(:jsbreak)
            end
            if jstart <= 147 do
                JR.lset(f, :healthArgs, JR.afrom(["", p_layer, __MODULE__.jm_p(this, 1), __MODULE__.jm_n(this, 2)]))
                JR.call(JR.call(JR.get(this, :behaviorExpressions), :jm_get, [JR.get(this, :type)]), :jm_processExtensionParams, [JR.lget(f, :healthArgs), JR.anew(4, 0, "I"), JR.anew(4, 0, "J"), JR.anew(4, 0.0, "F")])
                throw(:jsbreak)
            end
            if jstart <= 148 do
                JR.call(JR.call(JR.get(p_layer, :gdObject), :jm_turret, [__MODULE__.jm_p(this, 1)]), :jm_moveClockwise, [])
                throw(:jsbreak)
            end
            if jstart <= 149 do
                JR.call(JR.call(JR.get(p_layer, :gdObject), :jm_turret, [__MODULE__.jm_p(this, 1)]), :jm_moveCounterClockwise, [])
                throw(:jsbreak)
            end
            if jstart <= 150 do
                JR.call(JR.call(JR.get(p_layer, :gdObject), :jm_turret, [__MODULE__.jm_p(this, 1)]), :jm_moveToward, [JR.get(p_layer, :gdObject), __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3), __MODULE__.jm_n(this, 4)])
                throw(:jsbreak)
            end
            if jstart <= 151 do
                JR.call(JR.call(JR.get(p_layer, :gdObject), :jm_turret, [__MODULE__.jm_p(this, 1)]), :jm_aimToward, [p_layer, __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3)])
                throw(:jsbreak)
            end
            if jstart <= 152 do
                JR.call(JR.call(JR.get(p_layer, :gdObject), :jm_turret, [__MODULE__.jm_p(this, 1)]), :jm_aim, [p_layer, __MODULE__.jm_n(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 153 do
                (
                    JR.lset(f, :centers, J.ArrayList.jnew())
                    JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.lget(f, :centers)])
                    if JR.call(JR.lget(f, :centers), :jm_isEmpty, []) do
                        throw(:jsbreak)
                    end
                    JR.lset(f, :pivot, JR.get(JR.call(this, :jm_sourceLayer, [JR.lget(f, :centers)]), :gdObject))
                    JR.lset(f, :radius, __MODULE__.jm_n(this, 2))
                    JR.lset(f, :bearing, ((__MODULE__.jm_n(this, 3)) * (:math.pi() / 180.0)))
                    JR.call(p_layer, :jm_setPosition, [(JR.int32(JR.jround(((JR.call(JR.lget(f, :pivot), :jm_CenterX, []) * 1.0) + (JR.lget(f, :radius) * :math.cos(JR.lget(f, :bearing)))))) - JR.divide(JR.get(JR.get(p_layer, :gdObject), :width), 2)), (JR.int32(JR.jround(((JR.call(JR.lget(f, :pivot), :jm_CenterY, []) * 1.0) + (JR.lget(f, :radius) * :math.sin(JR.lget(f, :bearing)))))) - JR.divide(JR.get(JR.get(p_layer, :gdObject), :height), 2)), JR.call(p_layer, :jm_getZP, [])])
                    JR.call(p_layer, :jm_updateGDObject, [0])
                    throw(:jsbreak)
                )
            end
            if jstart <= 154 do
                (
                    JR.lset(f, :radius, __MODULE__.jm_n(this, 3))
                    JR.lset(f, :bearing, ((__MODULE__.jm_n(this, 4)) * (:math.pi() / 180.0)))
                    JR.call(p_layer, :jm_setPosition, [(JR.int32(JR.jround((__MODULE__.jm_n(this, 1) + (JR.lget(f, :radius) * :math.cos(JR.lget(f, :bearing)))))) - JR.divide(JR.get(JR.get(p_layer, :gdObject), :width), 2)), (JR.int32(JR.jround((__MODULE__.jm_n(this, 2) + (JR.lget(f, :radius) * :math.sin(JR.lget(f, :bearing)))))) - JR.divide(JR.get(JR.get(p_layer, :gdObject), :height), 2)), JR.call(p_layer, :jm_getZP, [])])
                    JR.call(p_layer, :jm_updateGDObject, [0])
                    throw(:jsbreak)
                )
            end
            if jstart <= 155 do
                JR.call(JR.get(JR.get(this, :state), :attracted), :jm_remove, [p_layer])
                throw(:jsbreak)
            end
            if jstart <= 156 do
                JR.lset(f, :magnets, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :magnets)])
                if JR.call(JR.lget(f, :magnets), :jm_isEmpty, []) do
                    throw(:jsbreak)
                end
                JR.lset(f, :magnet, JR.call(this, :jm_sourceLayer, [JR.lget(f, :magnets)]))
                JR.lset(f, :magneticX, (JR.int32(JR.call(JR.get(JR.lget(f, :magnet), :gdObject), :jm_CenterX, []) - JR.call(JR.get(p_layer, :gdObject), :jm_CenterX, [])) * 1.0))
                JR.lset(f, :magneticY, (JR.int32(JR.call(JR.get(JR.lget(f, :magnet), :gdObject), :jm_CenterY, []) - JR.call(JR.get(p_layer, :gdObject), :jm_CenterY, [])) * 1.0))
                JR.lset(f, :separation, JR.hypot(JR.lget(f, :magneticX), JR.lget(f, :magneticY)))
                if (JR.lget(f, :separation) < __MODULE__.jm_n(this, 3)) do
                    JR.call(JR.get(JR.get(this, :state), :attracted), :jm_put, [p_layer, true])
                end
                if JR.call(JR.get(JR.get(this, :state), :attracted), :jm_containsKey, [p_layer]) do
                    if ((JR.lget(f, :separation) == 0.0) || GDInstruction.jm_intersects(p_layer, JR.lget(f, :magnet))) do
                        JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_stop, [p_layer])
                    else
                        JR.lset(f, :speed, __MODULE__.jm_n(this, 4))
                        if J.Double.jm_isFinite(JR.lget(f, :speed)) do
                            JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_impulse, [p_layer, ((:math.atan2(JR.lget(f, :magneticY), JR.lget(f, :magneticX))) * (180.0 / :math.pi())), JR.lget(f, :speed), JR.get(JR.get(JR.get(this, :util), :globalsGameTickTimeDelayHelper), :timeDelta)])
                        end
                    end
                    if ((!("yes" == __MODULE__.jm_p(this, 5)) && !(__MODULE__.jm_p(this, 5) == "true")) && (JR.lget(f, :separation) >= __MODULE__.jm_n(this, 3))) do
                        JR.call(JR.get(JR.get(this, :state), :attracted), :jm_remove, [p_layer])
                    end
                end
                throw(:jsbreak)
            end
            if jstart <= 157 do
                JR.call(JR.get(p_layer, :rectanglePath), :jm_toggle, [])
                throw(:jsbreak)
            end
            if jstart <= 158 do
                JR.call(JR.get(p_layer, :rectanglePath), :jm_corner, [__MODULE__.jm_s(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 159 do
                JR.call(JR.get(p_layer, :rectanglePath), :jm_set, [JR.substring(JR.get(this, :type), JR.add(JR.call(JR.get(this, :type), :jm_lastIndexOf, [?:]), 1)), __MODULE__.jm_n(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 160 do
                JR.call(JR.get(JR.get(this, :state), :curves), :jm_assign, [p_layer, __MODULE__.jm_s(this, 2), (("yes" == __MODULE__.jm_p(this, 4)) || ("true" == __MODULE__.jm_p(this, 4)))])
                throw(:jsbreak)
            end
            if jstart <= 161 do
                JR.call(JR.get(JR.get(this, :state), :curves), :jm_position, [p_layer, __MODULE__.jm_n(this, 3)])
                throw(:jsbreak)
            end
            if jstart <= 162 do
                JR.call(JR.get(JR.get(this, :state), :curves), :jm_accelerate, [p_layer, __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3)])
                throw(:jsbreak)
            end
            if jstart <= 163 do
                JR.lset(f, :destinations, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.lget(f, :destinations)])
                if JR.call(JR.lget(f, :destinations), :jm_isEmpty, []) do
                    throw(:jsbreak)
                end
                JR.lset(f, :target, JR.get(JR.call(JR.lget(f, :destinations), :jm_get, [0]), :gdObject))
                JR.lset(f, :heading, ((:math.atan2(JR.int32(JR.call(JR.lget(f, :target), :jm_CenterY, []) - JR.call(JR.get(p_layer, :gdObject), :jm_CenterY, [])), JR.int32(JR.call(JR.lget(f, :target), :jm_CenterX, []) - JR.call(JR.get(p_layer, :gdObject), :jm_CenterX, [])))) * (180.0 / :math.pi())))
                if ("TourneVers" == JR.get(this, :type)) do
                    if ((JR.call(JR.lget(f, :target), :jm_CenterX, []) != JR.call(JR.get(p_layer, :gdObject), :jm_CenterX, [])) || (JR.call(JR.lget(f, :target), :jm_CenterY, []) != JR.call(JR.get(p_layer, :gdObject), :jm_CenterY, []))) do
                        JR.call(JR.get(p_layer, :gdObject), :jm_setAngle, [JR.int16(JR.jround(JR.lget(f, :heading))), p_layer])
                    end
                    throw(:jsbreak)
                end
                if (__MODULE__.jm_n(this, 3) == 0.0) do
                    JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_impulse, [p_layer, JR.lget(f, :heading), __MODULE__.jm_n(this, 2), JR.get(JR.get(JR.get(this, :util), :globalsGameTickTimeDelayHelper), :timeDelta)])
                else
                    if ((JR.get(this, :type) == "AddForceTowardObject") && ("1" == __MODULE__.jm_p(this, 3))) do
                    JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_add, [p_layer, JR.lget(f, :heading), __MODULE__.jm_n(this, 2)])
                else
                    JR.call(p_layer, :jm_AddForceUsingPolarCoordinates, [JR.lget(f, :heading), __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3)])
                end
                end
                throw(:jsbreak)
            end
            if jstart <= 164 do
                if ((((JR.get(this, :accumulatedForce) || JR.get(this, :createdOrbitTarget)) || JR.call(__MODULE__.jm_p(this, 2), :jm_contains, [".Value("]))) && (__MODULE__.jm_n(this, 3) != 0.0)) do
                    JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_add, [p_layer, __MODULE__.jm_n(this, 1), __MODULE__.jm_n(this, 2)])
                else
                    if ((__MODULE__.jm_n(this, 3) == 0.0) && !JR.call(__MODULE__.jm_p(this, 1), :jm_contains, ["LinearVelocityAngle("])) do
                    JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_impulse, [p_layer, __MODULE__.jm_n(this, 1), __MODULE__.jm_n(this, 2), JR.get(JR.get(JR.get(this, :util), :globalsGameTickTimeDelayHelper), :timeDelta)])
                else
                    JR.call(p_layer, :jm_AddForceUsingPolarCoordinates, [(if JR.call(__MODULE__.jm_p(this, 1), :jm_contains, ["LinearVelocityAngle("]), do: (JR.call(p_layer, :jm_linearVelocityAngle, []) * 1.0), else: __MODULE__.jm_n(this, 1)), __MODULE__.jm_n(this, 2), __MODULE__.jm_n(this, 3)])
                end
                end
                throw(:jsbreak)
            end
            if jstart <= 165 do
                JR.lset(f, :forceX, __MODULE__.jm_n(this, 1))
                JR.lset(f, :forceY, __MODULE__.jm_n(this, 2))
                if ("1" == __MODULE__.jm_p(this, 3)) do
                    JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_setVelocity, [p_layer, JR.lget(f, :forceX), JR.lget(f, :forceY)])
                else
                    JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_impulseXY, [p_layer, JR.lget(f, :forceX), JR.lget(f, :forceY), JR.get(JR.get(JR.get(this, :util), :globalsGameTickTimeDelayHelper), :timeDelta), JR.call(JR.get(this, :state), :jm_frameIndex, [])])
                end
                throw(:jsbreak)
            end
            if jstart <= 166 do
                if JR.get(this, :unlinkOnDelete) do
                    GDInstruction.jm_unlinkAll(p_layer)
                end
                JR.call(JR.get(this, :state), :jm_forgetStroke, [p_layer])
                JR.call(JR.get(JR.get(this, :state), :flock), :jm_remove, [p_layer])
                JR.call(p_layer, :jm_setDestroyed, [true])
                throw(:jsbreak)
            end
            if jstart <= 167 do
                JR.call(JR.get(this, :state), :jm_pauseObjectTimer, [p_layer, __MODULE__.jm_s(this, 1), ("PauseObjectTimer" == JR.get(this, :type))])
                throw(:jsbreak)
            end
            if jstart <= 168 do
                JR.call(JR.get(this, :state), :jm_removeObjectTimer, [p_layer, __MODULE__.jm_s(this, 1)])
                throw(:jsbreak)
            end
            if jstart <= 169 do
                JR.call(JR.get(this, :state), :jm_resetObjectTimer, [p_layer, __MODULE__.jm_s(this, 1)])
                throw(:jsbreak)
            end
            if jstart <= 170 do
                JR.rput(p_layer, :pathOverlay, JR.get(JR.get(this, :state), :paths))
                throw(:jsbreak)
            end
            if jstart <= 171 do
                JR.call(JR.get(JR.get(this, :state), :paths), :jm_setSpeedLimit, [p_layer, __MODULE__.jm_adjusted(this, JR.call(JR.get(JR.get(this, :state), :paths), :jm_limit, [p_layer]), 2)])
                throw(:jsbreak)
            end
            if jstart <= 172 do
                JR.lset(f, :walking, JR.call(JR.get(JR.get(this, :state), :topDown), :jm_moving, [p_layer]))
                JR.lset(f, :navigating, (JR.call(JR.get(this, :state), :jm_enabled, [p_layer, __MODULE__.jm_p(this, 2)]) && (JR.call(JR.get(JR.get(this, :state), :navigation), :jm_distanceSquared, [p_layer]) > 9)))
                JR.call(JR.get(this, :state), :jm_enableBehavior, [p_layer, __MODULE__.jm_p(this, 4), JR.lget(f, :walking)])
                JR.call(JR.get(this, :state), :jm_enableBehavior, [p_layer, __MODULE__.jm_p(this, 5), JR.lget(f, :navigating)])
                if ((!JR.lget(f, :walking) && !JR.lget(f, :navigating)) && JR.call(JR.get(p_layer, :gdObject), :jm_setAnimation, [JR.call(JR.get(p_layer, :gdObject), :jm_getAnimation, ["Idle"])])) do
                    JR.call(p_layer, :jm_resetAnimation, [])
                end
                throw(:jsbreak)
            end
            if jstart <= 173 do
                if JR.call(JR.get(this, :state), :jm_enabled, [p_layer, __MODULE__.jm_p(this, 1)]) do
                    JR.call(JR.get(JR.get(this, :state), :navigation), :jm_destination, [p_layer, JR.int32(JR.jround(__MODULE__.jm_n(this, 2))), JR.int32(JR.jround(__MODULE__.jm_n(this, 3)))])
                end
                throw(:jsbreak)
            end
            if jstart <= 174 do
                JR.call(JR.get(JR.get(this, :state), :paths), :jm_destination, [p_layer, JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))), JR.int32(JR.d2i(__MODULE__.jm_n(this, 4)))])
                throw(:jsbreak)
            end
            if jstart <= 175 do
                if !JR.call(JR.get(this, :creationBindings), :jm_isEmpty, []) do
                    JR.call(JR.get(this, :state), :jm_activateJoystick, [p_layer, JR.call(JR.get(this, :creationBindings), :jm_get, [0])])
                end
                throw(:jsbreak)
            end
            if jstart <= 176 do
                JR.lset(f, :fromAngle, (JR.call(JR.get(p_layer, :gdObject), :jm_Angle, []) * 1.0))
                JR.lset(f, :angleDistance, JR.ieee_remainder((__MODULE__.jm_n(this, 1) - JR.lget(f, :fromAngle)), 360))
                JR.lset(f, :turnLimit, (if (__MODULE__.jm_n(this, 2) == 0.0), do: 180, else: (abs(__MODULE__.jm_n(this, 2)) * JR.call(JR.get(this, :util), :jm_TimeDelta, []))))
                JR.call(JR.get(p_layer, :gdObject), :jm_setAngle, [JR.int16(JR.jround(JR.add(JR.lget(f, :fromAngle), max(-JR.lget(f, :turnLimit), min(JR.lget(f, :turnLimit), JR.lget(f, :angleDistance)))))), p_layer])
                throw(:jsbreak)
            end
            if jstart <= 177 do
                JR.call(p_layer, :jm_setUnits, [__MODULE__.jm_n(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 178 do
                JR.put(p_layer, :textureOffsetX, __MODULE__.jm_adjusted(this, JR.get(p_layer, :textureOffsetX), 1))
                throw(:jsbreak)
            end
            if jstart <= 179 do
                JR.put(p_layer, :textureOffsetY, __MODULE__.jm_adjusted(this, JR.get(p_layer, :textureOffsetY), 1))
                throw(:jsbreak)
            end
            if jstart <= 180 do
                JR.lset(f, :barriers, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.lget(f, :barriers)])
                JR.jforeach(JR.lget(f, :barriers), fn jitem -> JR.lset(f, :barrier, jitem) end, fn ->
                    if ((JR.lget(f, :barrier) != p_layer) && !JR.call(JR.lget(f, :barrier), :jm_isDestroyed, [])) do
                        if JR.call(JR.get(JR.get(this, :state), :navigation), :jm_containsObstacle, [JR.lget(f, :barrier)]) do
                            JR.call(JR.get(JR.get(this, :state), :topDown), :jm_useNavigationCollision, [p_layer])
                        else
                            JR.call(JR.get(JR.get(this, :state), :topDown), :jm_separate, [p_layer, JR.lget(f, :barrier)])
                        end
                    end
                end)
                throw(:jsbreak)
            end
            if jstart <= 181 do
                JR.lset(f, :aimX, (__MODULE__.jm_n(this, 1) - (JR.call(JR.get(p_layer, :gdObject), :jm_CenterX, []) * 1.0)))
                JR.lset(f, :aimY, (__MODULE__.jm_n(this, 2) - (JR.call(JR.get(p_layer, :gdObject), :jm_CenterY, []) * 1.0)))
                if ((JR.lget(f, :aimX) != 0.0) || (JR.lget(f, :aimY) != 0.0)) do
                    JR.lset(f, :targetHeading, ((:math.atan2(JR.lget(f, :aimY), JR.lget(f, :aimX))) * (180.0 / :math.pi())))
                    if ("1" == __MODULE__.jm_p(this, 4)) do
                        JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_add, [p_layer, JR.lget(f, :targetHeading), __MODULE__.jm_n(this, 3)])
                    else
                        JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_impulse, [p_layer, JR.lget(f, :targetHeading), __MODULE__.jm_n(this, 3), JR.get(JR.get(JR.get(this, :util), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    end
                end
                throw(:jsbreak)
            end
            if jstart <= 182 do
                JR.lset(f, :dx, ((__MODULE__.jm_n(this, 1) - (JR.call(JR.get(p_layer, :gdObject), :jm_X, []) * 1.0)) - (JR.get(JR.get(p_layer, :gdObject), :width) * 0.5)))
                JR.lset(f, :dy, ((__MODULE__.jm_n(this, 2) - (JR.call(JR.get(p_layer, :gdObject), :jm_Y, []) * 1.0)) - (JR.get(JR.get(p_layer, :gdObject), :height) * 0.5)))
                if ((JR.lget(f, :dx) != 0.0) || (JR.lget(f, :dy) != 0.0)) do
                    JR.lset(f, :destination, ((:math.atan2(JR.lget(f, :dy), JR.lget(f, :dx))) * (180.0 / :math.pi())))
                    JR.lset(f, :speed, abs(__MODULE__.jm_n(this, 3)))
                    JR.lset(f, :limit, (if (JR.lget(f, :speed) == 0.0), do: (180 * 1.0), else: (JR.lget(f, :speed) * JR.call(JR.get(this, :util), :jm_TimeDelta, []))))
                    JR.lset(f, :rotation, JR.ieee_remainder((JR.lget(f, :destination) - JR.call(JR.get(p_layer, :gdObject), :jm_Angle, [])), 360))
                    JR.lset(f, :angle, JR.add(JR.call(JR.get(p_layer, :gdObject), :jm_Angle, []), max(-JR.lget(f, :limit), min(JR.lget(f, :limit), JR.lget(f, :rotation)))))
                    JR.call(JR.get(p_layer, :gdObject), :jm_setAngle, [JR.int16(JR.jround(JR.lget(f, :angle))), p_layer])
                end
                throw(:jsbreak)
            end
            if jstart <= 183 do
                JR.lset(f, :setting, (if ((JR.alength(JR.get(this, :parameters)) > 2) && !(__MODULE__.jm_p(this, 2) == "")), do: __MODULE__.jm_p(this, 2), else: __MODULE__.jm_p(this, 1)))
                JR.call(JR.get(this, :state), :jm_setSwitch, [p_layer, (JR.call("yes", :jm_equalsIgnoreCase, [JR.lget(f, :setting)]) || (JR.lget(f, :setting) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 184 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_dragButton, [p_layer, __MODULE__.jm_s(this, 3)])
                throw(:jsbreak)
            end
            if jstart <= 185 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_release, [p_layer])
                throw(:jsbreak)
            end
            if jstart <= 186 do
                JR.call(JR.call(JR.get(this, :state), :jm_physics, []), :jm_dragSetting, [p_layer, JR.substring(JR.get(this, :type), JR.add(JR.call(JR.get(this, :type), :jm_lastIndexOf, ["::"]), 2)), __MODULE__.jm_n(this, 3)])
                throw(:jsbreak)
            end
            if jstart <= 187 do
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_layer, :gdObject), "__behavior." <> JR.str(__MODULE__.jm_p(this, 1)) <> ".RotationSpeed", __MODULE__.jm_n(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 188 do
                JR.call(JR.get(JR.get(this, :state), :panelControls), :jm_set, [p_layer, __MODULE__.jm_n(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 189 do
                JR.call(JR.get(this, :state), :jm_enableBehavior, [p_layer, "PanelSpriteSlider", ((("yes" == __MODULE__.jm_p(this, 1)) || ("oui" == __MODULE__.jm_p(this, 1))) || (__MODULE__.jm_p(this, 1) == "true"))])
                throw(:jsbreak)
            end
            if jstart <= 190 do
                JR.call(JR.call(p_layer, :jm_control, []), :jm_setChecked, [__MODULE__.jm_copySetting(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 191 do
                JR.lset(f, :inputValue, min(__MODULE__.jm_n(this, 2), JR.call(JR.get(JR.get(this, :state), :sliderMaximum), :jm_getOrDefault, [p_layer, J.Double.jstatic_MAX_VALUE()])))
                JR.call(JR.get(JR.get(this, :state), :sliderValues), :jm_put, [p_layer, JR.lget(f, :inputValue)])
                if JR.call(JR.get(this, :state), :jm_hasViewControl, [p_layer]) do
                    JR.call(JR.call(p_layer, :jm_control, []), :jm_setValue, [JR.lget(f, :inputValue)])
                end
                throw(:jsbreak)
            end
            if jstart <= 192 do
                (
                    JR.lset(f, :maximum, __MODULE__.jm_n(this, 2))
                    JR.call(JR.get(JR.get(this, :state), :sliderMaximum), :jm_put, [p_layer, JR.lget(f, :maximum)])
                    JR.call(JR.get(JR.get(this, :state), :sliderValues), :jm_put, [p_layer, min(JR.lget(f, :maximum), JR.call(JR.get(JR.get(this, :state), :sliderValues), :jm_getOrDefault, [p_layer, 0.0]))])
                    if JR.call(JR.get(this, :state), :jm_hasViewControl, [p_layer]) do
                        JR.call(JR.call(p_layer, :jm_control, []), :jm_setMaximum, [JR.lget(f, :maximum)])
                    end
                    throw(:jsbreak)
                )
            end
            if jstart <= 193 do
                JR.call(JR.get(p_layer, :bitmapText), :jm_setTint, [GDInstruction.jm_tintColor(__MODULE__.jm_s(this, 1))])
                throw(:jsbreak)
            end
            if jstart <= 194 do
                JR.call(JR.get(p_layer, :bitmapText), :jm_setText, [JR.add(((if ("+" == __MODULE__.jm_p(this, 1)), do: JR.call(JR.get(p_layer, :bitmapText), :jm_text, []), else: "")), __MODULE__.jm_s(this, 2))])
                throw(:jsbreak)
            end
            if jstart <= 195 do
                JR.call(JR.get(JR.get(this, :state), :platforms), :jm_mapControls, [p_layer, __MODULE__.jm_p(this, 2), __MODULE__.jm_p(this, 3), __MODULE__.jm_p(this, 4), __MODULE__.jm_p(this, 5), __MODULE__.jm_p(this, 6)])
                throw(:jsbreak)
            end
            if jstart <= 196 do
                __MODULE__.jm_recolor(this, p_layer)
                throw(:jsbreak)
            end
            if jstart <= 197 do
                JR.rput(p_layer, :recolorizer, GDRecolorizer.jstatic_EMPTY())
                throw(:jsbreak)
            end
            if jstart <= 198 do
                JR.lset(f, :tint, (if JR.call(__MODULE__.jm_p(this, 1), :jm_contains, ["RandomColor::"]), do: (JR.bit_or(JR.int32(0xff000000), JR.call(JR.get(this, :util), :jm_Random, [JR.int32(0xffffff)]))), else: GDInstruction.jm_tintColor(__MODULE__.jm_s(this, 1))))
                JR.rput(JR.get(p_layer, :gdObject), :basicColor, JR.call(JR.get(this, :util), :jm_createTint, [JR.lget(f, :tint)]))
                JR.call(p_layer, :jm_setBasicColor, [JR.get(JR.get(p_layer, :gdObject), :basicColor)])
                throw(:jsbreak)
            end
            if jstart <= 199 do
                JR.lset(f, :changeWidth, String.ends_with?(JR.get(this, :type), "::SetWidth"))
                JR.lset(f, :dimension, max(0, JR.int32(JR.jround(__MODULE__.jm_adjusted(this, (if JR.lget(f, :changeWidth), do: JR.get(JR.get(p_layer, :gdObject), :width), else: JR.get(JR.get(p_layer, :gdObject), :height)), 2)))))
                JR.call(JR.get(p_layer, :gdObject), :jm_updateSize, [(if JR.lget(f, :changeWidth), do: JR.lget(f, :dimension), else: JR.get(JR.get(p_layer, :gdObject), :width)), (if JR.lget(f, :changeWidth), do: JR.get(JR.get(p_layer, :gdObject), :height), else: JR.lget(f, :dimension))])
                JR.call(p_layer, :jm_updateSize, [])
                throw(:jsbreak)
            end
            if jstart <= 200 do
                JR.call(JR.get(p_layer, :gdObject), :jm_updateSize, [max(0, JR.int32(JR.jround(__MODULE__.jm_adjusted(this, JR.get(JR.get(p_layer, :gdObject), :width), 1)))), JR.get(JR.get(p_layer, :gdObject), :height)])
                JR.call(p_layer, :jm_updateSize, [])
                throw(:jsbreak)
            end
            if jstart <= 201 do
                JR.lset(f, :operatorIndex, (if (JR.get(this, :type) == "OpacityCapability::OpacityBehavior::SetValue"), do: 2, else: 1))
                JR.lset(f, :value, __MODULE__.jm_n(this, JR.int32(JR.lget(f, :operatorIndex) + 1)))
                JR.lset(f, :opacity, 0.0)
                jswitch = __MODULE__.jm_p(this, JR.lget(f, :operatorIndex))
                cond do
                    jswitch == "+" ->
                        JR.lset(f, :opacity, JR.add(JR.get(JR.get(p_layer, :gdObject), :opacity), JR.lget(f, :value)))
                        nil
                    jswitch == "-" ->
                        JR.lset(f, :opacity, (JR.get(JR.get(p_layer, :gdObject), :opacity) - JR.lget(f, :value)))
                        nil
                    jswitch == "*" ->
                        JR.lset(f, :opacity, (JR.get(JR.get(p_layer, :gdObject), :opacity) * JR.lget(f, :value)))
                        nil
                    jswitch == "/" ->
                        JR.lset(f, :opacity, (if (JR.lget(f, :value) == 0.0), do: JR.get(JR.get(p_layer, :gdObject), :opacity), else: JR.fdiv(JR.get(JR.get(p_layer, :gdObject), :opacity), JR.lget(f, :value))))
                        nil
                    true ->
                        JR.lset(f, :opacity, JR.lget(f, :value))
                end
                JR.rput(JR.get(p_layer, :gdObject), :opacity, JR.f32(max(0, min(255, JR.lget(f, :opacity)))))
                JR.call(p_layer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :util), :globalsGameTickTimeDelayHelper), :timeDelta)])
                throw(:jsbreak)
            end
            if jstart <= 202 do
                JR.lset(f, :scale, JR.f32(__MODULE__.jm_adjusted(this, JR.get(JR.get(p_layer, :gdObject), :scaleX), 2)))
                JR.rput(JR.get(p_layer, :gdObject), :scaleX, JR.lget(f, :scale))
                JR.rput(JR.get(p_layer, :gdObject), :scaleY, JR.lget(f, :scale))
                JR.call(p_layer, :jm_setScalable, [])
                JR.call(p_layer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :util), :globalsGameTickTimeDelayHelper), :timeDelta)])
                throw(:jsbreak)
            end
            if jstart <= 203 do
                JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_rotate, [p_layer, (__MODULE__.jm_n(this, 1) * JR.call(JR.get(this, :util), :jm_TimeDelta, []))])
                throw(:jsbreak)
            end
            if jstart <= 204 do
                JR.lset(f, :delta, __MODULE__.jm_n(this, 2))
                JR.lset(f, :previous, JR.call(JR.get(p_layer, :gdObject), :jm_Angle, []))
                JR.call(JR.get(p_layer, :gdObject), :jm_setAngle, [JR.int16(JR.d2i(((if ("+" == __MODULE__.jm_p(this, 1)), do: ((JR.lget(f, :previous) * 1.0) + JR.lget(f, :delta)), else: (if ("-" == __MODULE__.jm_p(this, 1)), do: ((JR.lget(f, :previous) * 1.0) - JR.lget(f, :delta)), else: JR.lget(f, :delta)))))), p_layer])
                throw(:jsbreak)
            end
            if jstart <= 205 do
                JR.call(JR.get(JR.get(this, :state), :eventForces), :jm_stop, [p_layer])
                throw(:jsbreak)
            end
            if jstart <= 206 do
                JR.lset(f, :prefix, (if (("+" == __MODULE__.jm_p(this, 2)) && JR.call(JR.get(this, :variables), :jm_has, [JR.get(p_layer, :gdObject), __MODULE__.jm_p(this, 1)])), do: JR.call(JR.call(JR.get(this, :variables), :jm_get, [JR.get(p_layer, :gdObject), __MODULE__.jm_p(this, 1)]), :jm_toString, []), else: ""))
                JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_layer, :gdObject), __MODULE__.jm_p(this, 1), JR.str(JR.lget(f, :prefix)) <> JR.str(__MODULE__.jm_s(this, 3))])
                throw(:jsbreak)
            end
            if jstart <= 207 do
                if ((JR.call(JR.get(this, :selection), :jm_size, []) == 1) || JR.call(JR.get(this, :state), :jm_dropped, [p_layer])) do
                    JR.lset(f, :milliseconds, (__MODULE__.jm_n(this, 2) * (((if String.ends_with?(JR.get(this, :type), "DraggingS"), do: 1000, else: 1)) * 1.0)))
                    JR.call(JR.get(this, :state), :jm_cancelDrag, [p_layer, JR.jround(JR.lget(f, :milliseconds)), __MODULE__.jm_s(this, 3)])
                end
                throw(:jsbreak)
            end
            if jstart <= 208 do
                JR.call(JR.get(this, :state), :jm_unstick, [p_layer])
                throw(:jsbreak)
            end
            if jstart <= 209 do
                JR.lset(f, :bases, J.ArrayList.jnew())
                JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 2), JR.lget(f, :bases)])
                if !JR.call(JR.lget(f, :bases), :jm_isEmpty, []) do
                    JR.lset(f, :base, JR.call(this, :jm_sourceLayer, [JR.lget(f, :bases)]))
                    if ((JR.alength(JR.get(this, :instanceFilters)) > 0) && (JR.call(JR.lget(f, :bases), :jm_size, []) > 1)) do
                        JR.jforeach(JR.lget(f, :bases), fn jitem -> JR.lset(f, :candidate, jitem) end, fn ->
                            if GDInstruction.jm_intersects(p_layer, JR.lget(f, :candidate)) do
                                JR.lset(f, :base, JR.lget(f, :candidate))
                                throw(:jbreak)
                            end
                        end)
                    end
                    JR.call(JR.get(this, :state), :jm_stick, [p_layer, JR.lget(f, :base)])
                end
                throw(:jsbreak)
            end
            if jstart <= 210 do
                if JR.call("Toggle", :jm_equalsIgnoreCase, [__MODULE__.jm_p(this, 2)]) do
                    __MODULE__.jm_toggle(this, JR.get(p_layer, :gdObject), __MODULE__.jm_p(this, 1))
                else
                    JR.call(JR.get(this, :variables), :jm_set, [JR.get(p_layer, :gdObject), __MODULE__.jm_p(this, 1), ((__MODULE__.jm_p(this, 2) == "true") || ("yes" == __MODULE__.jm_p(this, 2)))])
                end
                throw(:jsbreak)
            end
            if jstart <= 211 do
                __MODULE__.jm_toggle(this, JR.get(p_layer, :gdObject), __MODULE__.jm_p(this, 1))
                throw(:jsbreak)
            end
            if jstart <= 212 do
                JR.call(JR.get(this, :variables), :jm_pushString, [JR.get(p_layer, :gdObject), __MODULE__.jm_p(this, 1), __MODULE__.jm_s(this, 2)])
                throw(:jsbreak)
            end
            if jstart <= 213 do
                JR.call(JR.get(this, :variables), :jm_resize, [JR.get(p_layer, :gdObject), __MODULE__.jm_p(this, 1), JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))), 0, false])
                throw(:jsbreak)
            end
            if jstart <= 214 do
                JR.call(JR.get(this, :variables), :jm_resize, [JR.get(p_layer, :gdObject), __MODULE__.jm_p(this, 1), 0, __MODULE__.jm_n(this, 2), true])
                throw(:jsbreak)
            end
            if jstart <= 215 do
                JR.lset(f, :effect, __MODULE__.jm_s(this, 1))
                if !JR.call(JR.get(p_layer, :gdObject), :jm_hasEffect, [JR.lget(f, :effect)]) do
                    throw({:jreturn, nil})
                end
                JR.lset(f, :effects, JR.call(JR.get(this, :state), :jm_effects, [p_layer]))
                if (JR.get(this, :type) == "EnableEffect") do
                    JR.call(JR.lget(f, :effects), :jm_put, [JR.lget(f, :effect), JR.str((("yes" == __MODULE__.jm_p(this, 2)) || ("oui" == __MODULE__.jm_p(this, 2))))])
                else
                    JR.call(JR.lget(f, :effects), :jm_put, [JR.str(JR.lget(f, :effect)) <> "/" <> JR.str(__MODULE__.jm_s(this, 2)), (if (JR.get(this, :type) == "SetEffectDoubleParameter"), do: JR.str(__MODULE__.jm_n(this, 3)), else: __MODULE__.jm_s(this, 3))])
                end
                __MODULE__.jm_applyEffectColor(this, p_layer, JR.lget(f, :effect), JR.lget(f, :effects))
            end
        end)
    end)
  end


  def jm_tintColor(p_color) when (is_binary(p_color) or is_nil(p_color)) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if ((JR.string_length(p_color) == 7) && String.starts_with?(p_color, "\#")) do
            throw({:jreturn, JR.bit_or(JR.int32(0xff000000), JR.parse_integer(JR.substring(p_color, 1), 16, 32))})
        end
        l_first = JR.index_of(p_color, ?;)
        l_last = JR.call(p_color, :jm_lastIndexOf, [?;])
        if ((l_first < 1) || (l_last <= l_first)) do
            throw({:jexception, JR.exception("NumberFormatException", p_color)})
        end
        throw({:jreturn, JR.call(BasicColorUtil.jm_getInstance(), :jm_getARGB, [255, JR.parse_integer(String.trim(JR.substring(p_color, 0, l_first)), 10, 32), JR.parse_integer(String.trim(JR.substring(p_color, JR.int32(l_first + 1), l_last)), 10, 32), JR.parse_integer(String.trim(JR.substring(p_color, JR.int32(l_last + 1))), 10, 32)])})
    end)
  end

  def jm_tintColor(a1), do: JR.scall(GDInstructionOperands, :jm_tintColor, [a1])


  def jm_applyEffectColor(this, p_layer, p_effect, p_effects) when (is_binary(p_effect) or is_nil(p_effect)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_color = JR.call(p_effects, :jm_getOrDefault, [JR.str(p_effect) <> "/color", ""])
        if ("false" == JR.call(p_effects, :jm_get, [p_effect])) do
            if ((p_effect == JR.call(p_effects, :jm_get, ["/activeColor"])) && JR.call(JR.get(JR.get(this, :state), :originalColors), :jm_containsKey, [p_layer])) do
                JR.rput(JR.get(p_layer, :gdObject), :basicColor, JR.call(JR.get(JR.get(this, :state), :originalColors), :jm_remove, [p_layer]))
                JR.call(p_layer, :jm_setBasicColor, [JR.get(JR.get(p_layer, :gdObject), :basicColor)])
                JR.call(p_effects, :jm_remove, ["/activeColor"])
            end
            throw({:jreturn, nil})
        end
        if (l_color == "") do
            throw({:jreturn, nil})
        end
        JR.lset(f, :argb, 0)
        try do
            JR.lset(f, :argb, GDInstruction.jm_tintColor(l_color))
        catch
            jkind, jreason ->
                jexception = JR.jcatch(jkind, jreason, __STACKTRACE__)
                cond do
                    JR.exception_is(jexception, "NumberFormatException", J.NumberFormatException) ->
                        JR.lset(f, :invalidColor, jexception)
            throw({:jreturn, nil})
                    true -> throw({:jexception, jexception})
                end
        end
        if !JR.call(JR.get(JR.get(this, :state), :originalColors), :jm_containsKey, [p_layer]) do
            JR.call(JR.get(JR.get(this, :state), :originalColors), :jm_put, [p_layer, JR.get(JR.get(p_layer, :gdObject), :basicColor)])
        end
        JR.call(p_effects, :jm_put, ["/activeColor", p_effect])
        JR.rput(JR.get(p_layer, :gdObject), :basicColor, JR.call(SmallBasicColorCacheFactory.jm_getInstance(), :jm_getAndOrCreate, [JR.lget(f, :argb)]))
        JR.call(p_layer, :jm_setBasicColor, [JR.get(JR.get(p_layer, :gdObject), :basicColor)])
    end)
  end

  def jm_applyEffectColor(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_applyEffectColor, [this, a1, a2, a3])


  def jm_clamp(p_offset, p_min, p_max, p_size) when is_integer(p_offset) and is_integer(p_min) and is_integer(p_max) and is_integer(p_size) do
    JR.method(fn ->
      JR.class_init(__MODULE__)
      _ = nil
        if (JR.int32(p_max - p_min) < p_size) do
            throw({:jreturn, JR.int32(p_min + div((JR.int32(JR.int32(p_max - p_min) - p_size)), 2))})
        end
        throw({:jreturn, max(p_min, min(p_offset, JR.int32(p_max - p_size)))})
    end)
  end

  def jm_clamp(a1, a2, a3, a4), do: JR.scall(GDInstructionOperands, :jm_clamp, [a1, a2, a3, a4])


  def jm_expressionProperty(this, p_anyType, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      _ = nil
        if ((("ClampCamera" == JR.get(this, :type)) || ("SetCameraCenterX" == JR.get(this, :type))) || ("SetCameraCenterY" == JR.get(this, :type))) do
            if ("X" == p_name) do
                throw({:jreturn, (JR.int32(JR.int32(JR.call(p_anyType, :jm_X, []) + JR.call(JR.get(this, :state), :jm_cameraLeft, [JR.get(p_anyType, :gdLayerName)])) - JR.call(JR.get(this, :state), :jm_projectedOrigin, [JR.get(p_anyType, :gdLayerName), true])) * 1.0)})
            end
            if ("Y" == p_name) do
                throw({:jreturn, (JR.int32(JR.int32(JR.call(p_anyType, :jm_Y, []) + JR.call(JR.get(this, :state), :jm_cameraTop, [JR.get(p_anyType, :gdLayerName)])) - JR.call(JR.get(this, :state), :jm_projectedOrigin, [JR.get(p_anyType, :gdLayerName), false])) * 1.0)})
            end
        end
        throw({:jreturn, JR.scall(GDInstructionOperands, :jm_expressionProperty, [this, p_anyType, p_name])})
    end)
  end

  def jm_expressionProperty(this, a1, a2), do: JR.scall(GDInstructionOperands, :jm_expressionProperty, [this, a1, a2])


  def jm_pickedViewLayer(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :context), fn jitem -> JR.lset(f, :layer, jitem) end, fn ->
            if ((JR.lget(f, :layer) != nil) && JR.call(JR.get(this, :selection), :jm_contains, [JR.lget(f, :layer)])) do
                throw({:jreturn, JR.lget(f, :layer)})
            end
        end)
        throw({:jreturn, JR.call(JR.get(this, :selection), :jm_get, [0])})
    end)
  end


  def jm_clampCamera(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_name = __MODULE__.jm_s(this, 5)
        l_width = JR.call(JR.get(this, :util), :jm_SceneWindowWidth, [])
        l_height = JR.call(JR.get(this, :util), :jm_SceneWindowHeight, [])
        l_zoom = JR.call(JR.get(this, :state), :jm_cameraZoom, [l_name])
        l_visibleWidth = max(1, JR.int32(JR.jround(JR.fdiv((l_width * 1.0), l_zoom))))
        l_visibleHeight = max(1, JR.int32(JR.jround(JR.fdiv((l_height * 1.0), l_zoom))))
        l_dx = div((JR.int32(l_width - l_visibleWidth)), 2)
        l_dy = div((JR.int32(l_height - l_visibleHeight)), 2)
        l_left = JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 1))) - l_dx)
        l_top = JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 2))) - l_dy)
        l_right = JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 3))) - l_dx)
        l_bottom = JR.int32(JR.int32(JR.d2i(__MODULE__.jm_n(this, 4))) - l_dy)
        JR.call(JR.get(this, :state), :jm_limitFollow, [l_name, l_left, l_top, l_right, l_bottom, l_visibleWidth, l_visibleHeight])
        __MODULE__.jm_setCameraOrigin(this, l_name, GDInstruction.jm_clamp(JR.call(JR.get(this, :state), :jm_cameraLeft, [l_name]), l_left, l_right, l_visibleWidth), GDInstruction.jm_clamp(JR.call(JR.get(this, :state), :jm_cameraTop, [l_name]), l_top, l_bottom, l_visibleHeight))
    end)
  end


  def jm_moveCamera(this, p_horizontal) when is_boolean(p_horizontal) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_name = __MODULE__.jm_s(this, 3)
        l_left = JR.call(JR.get(this, :state), :jm_cameraLeft, [l_name])
        l_top = JR.call(JR.get(this, :state), :jm_cameraTop, [l_name])
        l_halfSize = div(((if p_horizontal, do: JR.call(JR.get(this, :util), :jm_SceneWindowWidth, []), else: JR.call(JR.get(this, :util), :jm_SceneWindowHeight, []))), 2)
        l_center = JR.int32(((if p_horizontal, do: l_left, else: l_top)) + l_halfSize)
        l_operand = __MODULE__.jm_n(this, 2)
        JR.lset(f, :next, 0)
        jswitch = __MODULE__.jm_p(this, 1)
        cond do
            jswitch == "+" ->
                JR.lset(f, :next, JR.int32(JR.d2i((((l_center * 1.0) + l_operand)))))
                nil
            jswitch == "-" ->
                JR.lset(f, :next, JR.int32(JR.d2i((((l_center * 1.0) - l_operand)))))
                nil
            jswitch == "*" ->
                JR.lset(f, :next, JR.int32(JR.d2i((((l_center * 1.0) * l_operand)))))
                nil
            jswitch == "/" ->
                if (l_operand == 0.0) do
                    throw({:jreturn, false})
                end
                JR.lset(f, :next, JR.int32(JR.d2i((JR.fdiv((l_center * 1.0), l_operand)))))
                nil
            jswitch == "=" or jswitch == "" ->
                JR.lset(f, :next, JR.int32(JR.d2i(l_operand)))
                nil
            true ->
                throw({:jexception, JR.exception("IllegalArgumentException", "Camera operator " <> JR.str(__MODULE__.jm_p(this, 1)))})
        end
        if JR.get(this, :roomView) do
            JR.call(JR.get(this, :state), :jm_centerWorldView, [l_name, (if p_horizontal, do: JR.int32(JR.lget(f, :next) - l_halfSize), else: l_left), (if p_horizontal, do: l_top, else: JR.int32(JR.lget(f, :next) - l_halfSize))])
        else
            __MODULE__.jm_setCameraOrigin(this, l_name, (if p_horizontal, do: JR.int32(JR.lget(f, :next) - l_halfSize), else: l_left), (if p_horizontal, do: l_top, else: JR.int32(JR.lget(f, :next) - l_halfSize)))
        end
        throw({:jreturn, true})
    end)
  end

  def jm_moveCamera(this, a1), do: JR.scall(GDInstructionOperands, :jm_moveCamera, [this, a1])


  def jm_setCameraOrigin(this, p_name, p_nextX, p_nextY) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_nextX) and is_integer(p_nextY) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :state), :jm_hasPhysics, []) || JR.call(JR.get(JR.get(this, :state), :platforms), :jm_hasBodies, [])) do
            JR.call(JR.get(this, :state), :jm_centerWorldView, [p_name, p_nextX, p_nextY])
            throw({:jreturn, nil})
        end
        l_deltaX = JR.int32(JR.call(JR.get(this, :state), :jm_cameraLeft, [p_name]) - p_nextX)
        l_deltaY = JR.int32(JR.call(JR.get(this, :state), :jm_cameraTop, [p_name]) - p_nextY)
        if ((l_deltaX == 0) && (l_deltaY == 0)) do
            throw({:jreturn, nil})
        end
        l_manager = JR.get(JR.get(this, :state), :layerManager)
        if (l_manager != nil) do
            (jloop_n305484 = fn jloop_n305484, l_i ->
              if (l_i < JR.call(l_manager, :jm_getSize, [])) do
                if JR.instance_of(JR.call(l_manager, :jm_getLayerAt, [l_i]), GDGameLayer) do
                    l_layer = JR.call(l_manager, :jm_getLayerAt, [l_i])
                    if (p_name == JR.get(JR.get(l_layer, :gdObject), :gdLayerName)) do
                        JR.call(l_layer, :jm_setPosition, [JR.add(JR.call(l_layer, :jm_getXP, []), l_deltaX), JR.add(JR.call(l_layer, :jm_getYP, []), l_deltaY), JR.call(l_layer, :jm_getZP, [])])
                        JR.call(l_layer, :jm_updateGDObject, [JR.get(JR.get(JR.get(this, :util), :globalsGameTickTimeDelayHelper), :timeDelta)])
                    end
                end
                jloop_n305484.(jloop_n305484, JR.int32(l_i + 1))
              end
            end
            jloop_n305484.(jloop_n305484, 0))
        end
        JR.call(JR.get(JR.get(this, :state), :cameraX), :jm_put, [p_name, p_nextX])
        JR.call(JR.get(JR.get(this, :state), :cameraY), :jm_put, [p_name, p_nextY])
    end)
  end

  def jm_setCameraOrigin(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_setCameraOrigin, [this, a1, a2, a3])


  def jm_hit(p_x, p_y, p_dx, p_dy, p_left, p_top, p_right, p_bottom, p_far) when is_number(p_x) and is_number(p_y) and is_number(p_dx) and is_number(p_dy) and is_number(p_left) and is_number(p_top) and is_number(p_right) and is_number(p_bottom) and is_boolean(p_far) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_dx = p_dx * 1.0
    p_dy = p_dy * 1.0
    p_left = p_left * 1.0
    p_top = p_top * 1.0
    p_right = p_right * 1.0
    p_bottom = p_bottom * 1.0
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        JR.lset(f, :enter, 0.0)
        JR.lset(f, :exit, 1.0)
        if (p_dx == 0.0) do
            if ((p_x < p_left) || (p_x > p_right)) do
                throw({:jreturn, J.Double.jstatic_NaN()})
            end
        else
            JR.lset(f, :enter, max(JR.lget(f, :enter), JR.fdiv(((((if (p_dx > 0.0), do: p_left, else: p_right)) - p_x)), p_dx)))
            JR.lset(f, :exit, min(JR.lget(f, :exit), JR.fdiv(((((if (p_dx > 0.0), do: p_right, else: p_left)) - p_x)), p_dx)))
        end
        if (p_dy == 0.0) do
            if ((p_y < p_top) || (p_y > p_bottom)) do
                throw({:jreturn, J.Double.jstatic_NaN()})
            end
        else
            JR.lset(f, :enter, max(JR.lget(f, :enter), JR.fdiv(((((if (p_dy > 0.0), do: p_top, else: p_bottom)) - p_y)), p_dy)))
            JR.lset(f, :exit, min(JR.lget(f, :exit), JR.fdiv(((((if (p_dy > 0.0), do: p_bottom, else: p_top)) - p_y)), p_dy)))
        end
        throw({:jreturn, (if (JR.lget(f, :enter) > JR.lget(f, :exit)), do: J.Double.jstatic_NaN(), else: (if p_far, do: JR.lget(f, :exit), else: JR.lget(f, :enter)))})
    end)
  end

  def jm_hit(a1, a2, a3, a4, a5, a6, a7, a8, a9), do: JR.scall(GDInstructionOperands, :jm_hit, [a1, a2, a3, a4, a5, a6, a7, a8, a9])


  def jm_boxHit(p_state, p_distance, p_left, p_top, p_right, p_bottom, p_z, p_depth) when is_number(p_distance) and is_number(p_left) and is_number(p_top) and is_number(p_right) and is_number(p_bottom) and is_number(p_z) and is_number(p_depth) do
    p_distance = p_distance * 1.0
    p_left = p_left * 1.0
    p_top = p_top * 1.0
    p_right = p_right * 1.0
    p_bottom = p_bottom * 1.0
    p_z = p_z * 1.0
    p_depth = p_depth * 1.0
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        l_dx = (JR.get(p_state, :rayDX) * p_distance)
        l_dy = (JR.get(p_state, :rayDY) * p_distance)
        JR.lset(f, :entry, GDInstruction.jm_hit(JR.get(p_state, :rayX), JR.get(p_state, :rayY), l_dx, l_dy, p_left, p_top, p_right, p_bottom, false))
        JR.lset(f, :exit, GDInstruction.jm_hit(JR.get(p_state, :rayX), JR.get(p_state, :rayY), l_dx, l_dy, p_left, p_top, p_right, p_bottom, true))
        l_dz = (JR.get(p_state, :rayDZ) * p_distance)
        if (l_dz == 0.0) do
            if ((JR.get(p_state, :rayZ) < p_z) || (JR.get(p_state, :rayZ) > (p_z + p_depth))) do
                throw({:jreturn, J.Double.jstatic_NaN()})
            end
        else
            JR.lset(f, :entry, max(JR.lget(f, :entry), JR.fdiv(((((if (l_dz > 0.0), do: p_z, else: (p_z + p_depth))) - JR.get(p_state, :rayZ))), l_dz)))
            JR.lset(f, :exit, min(JR.lget(f, :exit), JR.fdiv(((((if (l_dz > 0.0), do: (p_z + p_depth), else: p_z)) - JR.get(p_state, :rayZ))), l_dz)))
        end
        throw({:jreturn, (if (JR.lget(f, :entry) <= JR.lget(f, :exit)), do: (JR.lget(f, :entry) * p_distance), else: J.Double.jstatic_NaN())})
    end)
  end

  def jm_boxHit(a1, a2, a3, a4, a5, a6, a7, a8), do: JR.scall(GDInstructionOperands, :jm_boxHit, [a1, a2, a3, a4, a5, a6, a7, a8])


  def jm_castViewRay(this, p_picked) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if !JR.get(JR.get(this, :state), :hasViewRay) do
            throw({:jexception, JR.exception("IllegalStateException", "Camera view ray unavailable")})
        end
        l_range = __MODULE__.jm_n(this, 2)
        if !((l_range > 0.0)) do
            throw({:jreturn, false})
        end
        JR.call(this, :jm_collect, [__MODULE__.jm_p(this, 1), JR.get(this, :selection)])
        JR.lset(f, :best, -1)
        JR.lset(f, :nearest, J.Double.jstatic_POSITIVE_INFINITY())
        JR.lset(f, :index, 0)
        JR.jfor(fn -> (JR.lget(f, :index) < JR.call(JR.get(this, :selection), :jm_size, [])) end, fn -> JR.lpostinc(f, :index, 1, :int32) end, fn ->
            l_layer = JR.call(JR.get(this, :selection), :jm_get, [JR.lget(f, :index)])
            if JR.call(l_layer, :jm_isDestroyed, []) do
                throw(:jcontinue)
            end
            l_anyType = JR.get(l_layer, :gdObject)
            if !JR.call(JR.get(this, :variables), :jm_has, [l_anyType, "ProjectionDepth"]) do
                throw(:jcontinue)
            end
            l_z = JR.call((JR.call(JR.get(this, :variables), :jm_get, [l_anyType, "ProjectionZ"])), :jm_doubleValue, [])
            l_depth = JR.call((JR.call(JR.get(this, :variables), :jm_get, [l_anyType, "ProjectionDepth"])), :jm_doubleValue, [])
            l_hit = GDInstruction.jm_boxHit(JR.get(this, :state), l_range, JR.call(l_anyType, :jm_X, []), JR.call(l_anyType, :jm_Y, []), JR.call(l_anyType, :jm_X2, []), JR.call(l_anyType, :jm_Y2, []), l_z, l_depth)
            if (l_hit < JR.lget(f, :nearest)) do
                JR.lset(f, :nearest, l_hit)
                JR.lset(f, :best, JR.lget(f, :index))
            end
        end)
        if (JR.lget(f, :best) < 0) do
            throw({:jreturn, false})
        end
        JR.put(JR.get(this, :state), :intersectionX, (JR.get(JR.get(this, :state), :rayX) + (JR.lget(f, :nearest) * JR.get(JR.get(this, :state), :rayDX))))
        JR.put(JR.get(this, :state), :intersectionY, (JR.get(JR.get(this, :state), :rayY) + (JR.lget(f, :nearest) * JR.get(JR.get(this, :state), :rayDY))))
        __MODULE__.jm_pick(this, p_picked, JR.call(JR.get(this, :selection), :jm_get, [JR.lget(f, :best)]))
        throw({:jreturn, true})
    end)
  end


  def jm_withRayMask(this, p_name, p_animation, p_polygons) when (is_binary(p_name) or is_nil(p_name)) and is_integer(p_animation) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_masks = JR.anew(JR.int32(JR.alength(JR.get(this, :rayMasks)) + 1), nil)
        JR.arraycopy(JR.get(this, :rayMasks), 0, l_masks, 0, JR.alength(JR.get(this, :rayMasks)))
        JR.aset(l_masks, JR.alength(JR.get(this, :rayMasks)), RayMask.jnew(p_name, p_animation, p_polygons))
        JR.rput(this, :rayMasks, l_masks)
        throw({:jreturn, this})
    end)
  end

  def jm_withRayMask(this, a1, a2, a3), do: JR.scall(GDInstructionOperands, :jm_withRayMask, [this, a1, a2, a3])


  def jm_hitPolygon(p_points, p_x, p_y, p_dx, p_dy, p_far) when is_number(p_x) and is_number(p_y) and is_number(p_dx) and is_number(p_dy) and is_boolean(p_far) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_dx = p_dx * 1.0
    p_dy = p_dy * 1.0
    JR.method(fn ->
      JR.class_init(__MODULE__)
      f = JR.frame()
      _ = f
        JR.lset(f, :best, J.Double.jstatic_NaN())
        JR.lset(f, :i, 0)
        JR.jfor(fn -> (JR.lget(f, :i) < JR.alength(p_points)) end, fn -> JR.lset(f, :i, JR.int32(JR.lget(f, :i) + 2)) end, fn ->
            l_next = rem((JR.int32(JR.lget(f, :i) + 2)), JR.alength(p_points))
            l_edgeX = (JR.aget(p_points, l_next) - JR.aget(p_points, JR.lget(f, :i)))
            l_edgeY = (JR.aget(p_points, JR.int32(l_next + 1)) - JR.aget(p_points, JR.int32(JR.lget(f, :i) + 1)))
            l_cross = ((p_dx * l_edgeY) - (p_dy * l_edgeX))
            if (abs(l_cross) < 1.0e-10) do
                throw(:jcontinue)
            end
            l_px = (JR.aget(p_points, JR.lget(f, :i)) - p_x)
            l_py = (JR.aget(p_points, JR.int32(JR.lget(f, :i) + 1)) - p_y)
            l_t = JR.fdiv((((l_px * l_edgeY) - (l_py * l_edgeX))), l_cross)
            l_u = JR.fdiv((((l_px * p_dy) - (l_py * p_dx))), l_cross)
            if ((((l_u < 0.0) || (l_u > 1.0)) || (l_t < 0.0)) || (l_t > 1.0)) do
                throw(:jcontinue)
            end
            if (J.Double.jm_isNaN(JR.lget(f, :best)) || ((if p_far, do: (l_t > JR.lget(f, :best)), else: (l_t < JR.lget(f, :best))))) do
                JR.lset(f, :best, l_t)
            end
        end)
        throw({:jreturn, JR.lget(f, :best)})
    end)
  end

  def jm_hitPolygon(a1, a2, a3, a4, a5, a6), do: JR.scall(GDInstructionOperands, :jm_hitPolygon, [a1, a2, a3, a4, a5, a6])


  def jm_spriteHit(this, p_anyType, p_x, p_y, p_dx, p_dy, p_far) when is_number(p_x) and is_number(p_y) and is_number(p_dx) and is_number(p_dy) and is_boolean(p_far) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    p_dx = p_dx * 1.0
    p_dy = p_dy * 1.0
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :rayMasks), fn jitem -> JR.lset(f, :mask, jitem) end, fn ->
            if (!JR.call(JR.get(JR.lget(f, :mask), :name), :jm_equals, [JR.get(p_anyType, :name)]) || (JR.get(JR.lget(f, :mask), :animation) != JR.get(p_anyType, :animation))) do
                throw(:jcontinue)
            end
            if ((JR.get(p_anyType, :scaleX) == 0.0) || (JR.get(p_anyType, :scaleY) == 0.0)) do
                throw({:jreturn, J.Double.jstatic_NaN()})
            end
            l_originX = ((if (JR.get(p_anyType, :scaleX) < 0.0), do: JR.call(p_anyType, :jm_X2, []), else: JR.call(p_anyType, :jm_X, [])) * 1.0)
            l_originY = ((if (JR.get(p_anyType, :scaleY) < 0.0), do: JR.call(p_anyType, :jm_Y2, []), else: JR.call(p_anyType, :jm_Y, [])) * 1.0)
            JR.lset(f, :best, J.Double.jstatic_NaN())
            JR.jforeach(JR.get(JR.lget(f, :mask), :polygons), fn jitem -> JR.lset(f, :polygon, jitem) end, fn ->
                l_t = GDInstruction.jm_hitPolygon(JR.lget(f, :polygon), JR.fdiv(((p_x - l_originX)), (JR.get(p_anyType, :scaleX) * 1.0)), JR.fdiv(((p_y - l_originY)), (JR.get(p_anyType, :scaleY) * 1.0)), JR.fdiv(p_dx, (JR.get(p_anyType, :scaleX) * 1.0)), JR.fdiv(p_dy, (JR.get(p_anyType, :scaleY) * 1.0)), p_far)
                if (J.Double.jm_isNaN(JR.lget(f, :best)) || ((if p_far, do: (l_t > JR.lget(f, :best)), else: (l_t < JR.lget(f, :best))))) do
                    JR.lset(f, :best, l_t)
                end
            end)
            throw({:jreturn, JR.lget(f, :best)})
        end)
        throw({:jreturn, GDInstruction.jm_hit(p_x, p_y, p_dx, p_dy, JR.call(p_anyType, :jm_X, []), JR.call(p_anyType, :jm_Y, []), JR.call(p_anyType, :jm_X2, []), JR.call(p_anyType, :jm_Y2, []), p_far)})
    end)
  end

  def jm_spriteHit(this, a1, a2, a3, a4, a5, a6), do: JR.scall(GDInstructionOperands, :jm_spriteHit, [this, a1, a2, a3, a4, a5, a6])


  def jm_raycast(this, p_picked) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_x = __MODULE__.jm_n(this, 1)
        l_y = __MODULE__.jm_n(this, 2)
        l_polar = (JR.get(this, :type) == "Raycast")
        l_first = __MODULE__.jm_n(this, 3)
        l_second = __MODULE__.jm_n(this, 4)
        l_dx = (if l_polar, do: (:math.cos(((l_first) * (:math.pi() / 180.0))) * l_second), else: (l_first - l_x))
        l_dy = (if l_polar, do: (:math.sin(((l_first) * (:math.pi() / 180.0))) * l_second), else: (l_second - l_y))
        l_far = JR.get(this, :inverted)
        JR.lset(f, :best, ((if l_far, do: -1, else: 2) * 1.0))
        JR.lset(f, :found, -1)
        (jloop_n312990 = fn jloop_n312990, l_i ->
          if (l_i < JR.call(JR.get(this, :selection), :jm_size, [])) do
            l_anyType = JR.get(JR.call(JR.get(this, :selection), :jm_get, [l_i]), :gdObject)
            l_radians = (((if l_polar, do: JR.call(l_anyType, :jm_Angle, []), else: 0)) * (:math.pi() / 180.0))
            l_cos = :math.cos(l_radians)
            l_sin = :math.sin(l_radians)
            l_ox = (JR.add(l_x, (JR.get(this, :originX) * abs(JR.get(l_anyType, :scaleX)))) - JR.call(l_anyType, :jm_CenterX, []))
            l_oy = (JR.add(l_y, (JR.get(this, :originY) * abs(JR.get(l_anyType, :scaleY)))) - JR.call(l_anyType, :jm_CenterY, []))
            l_fraction = __MODULE__.jm_spriteHit(this, l_anyType, (((JR.call(l_anyType, :jm_CenterX, []) * 1.0) + (l_ox * l_cos)) + (l_oy * l_sin)), (((JR.call(l_anyType, :jm_CenterY, []) * 1.0) + (l_oy * l_cos)) - (l_ox * l_sin)), ((l_dx * l_cos) + (l_dy * l_sin)), ((l_dy * l_cos) - (l_dx * l_sin)), l_far)
            if (if l_far, do: (l_fraction >= JR.lget(f, :best)), else: (l_fraction <= JR.lget(f, :best))) do
                JR.lset(f, :best, l_fraction)
                JR.lset(f, :found, l_i)
            end
            jloop_n312990.(jloop_n312990, JR.int32(l_i + 1))
          end
        end
        jloop_n312990.(jloop_n312990, 0))
        if (JR.lget(f, :found) < 0) do
            throw({:jreturn, false})
        end
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), __MODULE__.jm_p(this, 5), (l_x + (JR.lget(f, :best) * l_dx))])
        JR.call(JR.get(this, :variables), :jm_set, [JR.get(this, :scene), __MODULE__.jm_p(this, 6), (l_y + (JR.lget(f, :best) * l_dy))])
        if (JR.get(this, :resultNode) >= 0) do
            l_hits = JR.call(JR.get(this, :state), :jm_picks, [JR.get(this, :resultNode)])
            JR.jforeach(JR.get(this, :selection), fn jitem -> JR.lset(f, :target, jitem) end, fn ->
                JR.call(l_hits, :jm_consider, [JR.lget(f, :target)])
            end)
            JR.call(l_hits, :jm_include, [JR.call(JR.get(this, :selection), :jm_get, [JR.lget(f, :found)])])
        end
        __MODULE__.jm_pick(this, p_picked, JR.call(JR.get(this, :selection), :jm_get, [JR.lget(f, :found)]))
        throw({:jreturn, true})
    end)
  end
end


