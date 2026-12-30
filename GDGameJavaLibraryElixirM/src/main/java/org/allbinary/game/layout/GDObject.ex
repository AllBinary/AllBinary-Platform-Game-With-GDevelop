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
# package org.allbinary.game.layout

defmodule GDObject do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_turret), do: String
  def jparam_type(:jm_hasEffect), do: String
  def jparam_type(:jm_getAnimation), do: String
  def jparam_type(:jm_setAnimation), do: String
  def jparam_type(:jm_Width), do: Graphics
  def jparam_type(:jm_Height), do: Graphics
  def jparam_type(:jm_AngleToObject), do: GDObject
  def jparam_type(:jm_intersectsCenteredParts), do: GDObject
  def jparam_type(:jm_PointX), do: GPoint
  def jparam_type(:jm_PointY), do: GPoint
  def jparam_type(:jm_Angle), do: GDGameLayer
  def jparam_type(_), do: nil

def jstatic_NO_SHARED_FRAME(), do: JR.static_get(__MODULE__, :NO_SHARED_FRAME, fn -> nil end)
  def jstatic_set_NO_SHARED_FRAME(value), do: JR.static_put(__MODULE__, :NO_SHARED_FRAME, value)
def jstatic_NO_TURRETS(), do: JR.static_get(__MODULE__, :NO_TURRETS, fn -> nil end)
  def jstatic_set_NO_TURRETS(value), do: JR.static_put(__MODULE__, :NO_TURRETS, value)
def jstatic_NO_PARTS(), do: JR.static_get(__MODULE__, :NO_PARTS, fn -> nil end)
  def jstatic_set_NO_PARTS(value), do: JR.static_put(__MODULE__, :NO_PARTS, value)
def jstatic_NO_ANIMATION_PARTS(), do: JR.static_get(__MODULE__, :NO_ANIMATION_PARTS, fn -> nil end)
  def jstatic_set_NO_ANIMATION_PARTS(value), do: JR.static_put(__MODULE__, :NO_ANIMATION_PARTS, value)

  # Java static initialization (field initializers and static blocks in source order)
  def jclinit() do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_SHARED_FRAME, fn -> jstatic_set_NO_SHARED_FRAME(JR.anew(0, nil)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_TURRETS, fn -> jstatic_set_NO_TURRETS(JR.anew(0, nil)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_PARTS, fn -> jstatic_set_NO_PARTS(JR.anew(0, nil)) end)
    end)
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JR.clinit_field(__MODULE__, :NO_ANIMATION_PARTS, fn -> jstatic_set_NO_ANIMATION_PARTS(JR.anew(0, nil)) end)
    end)
    nil
  end

  def jdefaults(this) do
    _ = this
    JR.put(this, :logUtil, nil)
    JR.put(this, :noDecimalTrigTable, nil)
    JR.put(this, :initialVariables, nil)
    JR.put(this, :name, nil)
    JR.put(this, :type, nil)
    JR.put(this, :behaviorArray, nil)
    JR.put(this, :isBehaviorEnabledArray, nil)
    JR.put(this, :hasBehaviorArray, nil)
    JR.put(this, :offsetBehavior, nil)
    JR.put(this, :xP, 0)
    JR.put(this, :yP, 0)
    JR.put(this, :zOrder, 0)
    JR.put(this, :placementDepthBase, 0)
    JR.put(this, :gdLayerName, nil)
    JR.put(this, :sharedFrame, nil)
    JR.put(this, :rotationP, 0.0)
    JR.put(this, :rotationZP, 0.0)
    JR.put(this, :angleP, 0)
    JR.put(this, :movement_angle, 0)
    JR.put(this, :scaleX, 0.0)
    JR.put(this, :scaleY, 0.0)
    JR.put(this, :initScaleX, 0.0)
    JR.put(this, :initScaleY, 0.0)
    JR.put(this, :customScale, 0.0)
    JR.put(this, :maskAnchorX, 0.0)
    JR.put(this, :maskAnchorY, 0.0)
    JR.put(this, :animation, 0)
    JR.put(this, :video, nil)
    JR.put(this, :turrets, nil)
    JR.put(this, :timeScale, 0.0)
    JR.put(this, :animationMixingDuration, 0.0)
    JR.put(this, :opacity, 0.0)
    JR.put(this, :basicColor, nil)
    JR.put(this, :widthAtInitialScale, 0)
    JR.put(this, :heightAtInitialScale, 0)
    JR.put(this, :width, 0)
    JR.put(this, :height, 0)
    JR.put(this, :halfWidth, 0)
    JR.put(this, :halfHeight, 0)
    JR.put(this, :updateSinceSetAngle, false)
    JR.put(this, :forceAngle, 0)
    JR.put(this, :remainderX, 0.0)
    JR.put(this, :remainderY, 0.0)
    JR.put(this, :centeredParts, nil)
    JR.put(this, :animationParts, nil)
    JR.put(this, :orbitSurface, false)
    JR.put(this, :boxOriginX, 0.0)
    JR.put(this, :boxOriginY, 0.0)
    JR.put(this, :centerAtOrigin, false)
    JR.put(this, :offsetX, 0.0)
    JR.put(this, :offsetY, 0.0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :logUtil, LogUtil.jm_getInstance())
        JR.rput(this, :noDecimalTrigTable, NoDecimalTrigTable.jm_getInstance())
        JR.rput(this, :initialVariables, GDInitialVariables.jm_getInstance())
        
        
        JR.rput(this, :behaviorArray, JR.anew(JR.get(GDBehaviorUtil.jm_getInstance(), :MAX), nil))
        JR.rput(this, :isBehaviorEnabledArray, JR.anew(10, false, "Z"))
        JR.rput(this, :hasBehaviorArray, JR.anew(10, false, "Z"))
        
        
        
        
        
        JR.rput(this, :gdLayerName, "")
        JR.rput(this, :sharedFrame, GDObject.jstatic_NO_SHARED_FRAME())
        
        
        
        
        JR.put(this, :scaleX, 1.0)
        JR.put(this, :scaleY, 1.0)
        JR.put(this, :initScaleX, 1.0)
        JR.put(this, :initScaleY, 1.0)
        JR.put(this, :customScale, 1.0)
        
        
        
        JR.rput(this, :video, GDVideoTimeline.jstatic_EMPTY())
        JR.rput(this, :turrets, GDObject.jstatic_NO_TURRETS())
        JR.put(this, :timeScale, 1.0)
        
        JR.put(this, :opacity, 255.0)
        JR.rput(this, :basicColor, JR.get(BasicColorFactory.jm_getInstance(), :NULL_COLOR))
        
        
        
        
        
        
        
        JR.put(this, :forceAngle, 0)
        
        
        JR.rput(this, :centeredParts, GDObject.jstatic_NO_PARTS())
        JR.rput(this, :animationParts, GDObject.jstatic_NO_ANIMATION_PARTS())
        
        
        
        
        JR.put(this, :offsetX, JR.call(GDConfig.jm_getInstance(), :jm_getInverseScale, []))
        JR.put(this, :offsetY, 1.00)
    nil
  end


  def jm_configureTurret(this, p_name, p_minimum, p_maximum, p_speedMax, p_acceleration, p_deceleration, p_rotate) when (is_binary(p_name) or is_nil(p_name)) and is_number(p_minimum) and is_number(p_maximum) and is_number(p_speedMax) and is_number(p_acceleration) and is_number(p_deceleration) and is_boolean(p_rotate) do
    p_minimum = p_minimum * 1.0
    p_maximum = p_maximum * 1.0
    p_speedMax = p_speedMax * 1.0
    p_acceleration = p_acceleration * 1.0
    p_deceleration = p_deceleration * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        l_configured = JR.anew(JR.int32(JR.alength(JR.get(this, :turrets)) + 1), nil)
        JR.arraycopy(JR.get(this, :turrets), 0, l_configured, 0, JR.alength(JR.get(this, :turrets)))
        JR.aset(l_configured, JR.alength(JR.get(this, :turrets)), GDTurret.jnew(p_name, p_minimum, p_maximum, p_speedMax, p_acceleration, p_deceleration, p_rotate))
        JR.rput(this, :turrets, l_configured)
    end)
  end


  def jm_turret(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.jforeach(JR.get(this, :turrets), fn jitem -> JR.lset(f, :turret, jitem) end, fn ->
            if JR.call(JR.get(JR.lget(f, :turret), :name), :jm_equals, [p_name]) do
                throw({:jreturn, JR.lget(f, :turret)})
            end
        end)
        throw({:jexception, JR.exception("IllegalArgumentException", "Unknown turret " <> JR.str(p_name))})
    end)
  end


  def jm_configureClip(this, p_frames, p_strip, p_rate, p_loop, p_volume) when is_integer(p_frames) and is_integer(p_strip) and is_number(p_rate) and is_boolean(p_loop) and is_number(p_volume) do
    p_rate = p_rate * 1.0
    p_volume = p_volume * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.rput(this, :video, GDVideoTimeline.jnew(p_frames, p_strip, p_rate, p_loop, p_volume))
    end)
  end


  def jnew(p_width, p_height, p_name, p_type) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_width, p_height, p_name, p_type)
    this
  end

  def jinit(this, p_width, p_height, p_name, p_type) when is_integer(p_width) and is_integer(p_height) and (is_binary(p_name) or is_nil(p_name)) and (is_binary(p_type) or is_nil(p_type)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
      JObject.jinit(this)
      jinitfields(this)
        JR.rput(this, :name, p_name)
        JR.rput(this, :type, p_type)
        JR.call(this, :jm_updateSize, [p_width, p_height])
        l_features = Features.jm_getInstance()
        l_openGLFeatureFactory = OpenGLFeatureFactory.jm_getInstance()
        if (JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_2D_AND_3D)]) || JR.call(l_features, :jm_isFeature, [JR.get(l_openGLFeatureFactory, :OPENGL_3D)])) do
            JR.rput(this, :offsetBehavior, BaseOffsetBehavior.jm_getInstance())
        else
            JR.rput(this, :offsetBehavior, OffsetBehavior.jm_getInstance())
        end
    end)
  end


  def jm_set(this, p_unknown, p_x, p_y, p_zOrder) when (is_binary(p_unknown) or is_nil(p_unknown)) and is_integer(p_x) and is_integer(p_y) and is_integer(p_zOrder) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :xP, p_x)
        JR.put(this, :yP, p_y)
        JR.put(this, :remainderX, 0.0)
        JR.put(this, :remainderY, 0.0)
        JR.put(this, :zOrder, p_zOrder)
        JR.put(this, :placementDepthBase, 0)
    end)
  end

  def jm_set(this, p_unknown, p_x, p_y, p_zOrder) when (is_binary(p_unknown) or is_nil(p_unknown)) and is_number(p_x) and is_number(p_y) and is_integer(p_zOrder) do
    p_x = p_x * 1.0
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_set, [p_unknown, JR.int32(JR.d2i(p_x)), JR.int32(JR.d2i(p_y)), p_zOrder])
    end)
  end



  def jm_updateScale(this, p_scaleX, p_scaleY) when is_number(p_scaleX) and is_number(p_scaleY) do
    p_scaleX = JR.f32(p_scaleX)
    p_scaleY = JR.f32(p_scaleY)
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :initScaleX, p_scaleX)
        JR.put(this, :initScaleY, p_scaleY)
        JR.call(this, :jm_updateSize, [JR.int32(JR.d2i(((JR.i2f(JR.get(this, :width)) * p_scaleX)))), JR.int32(JR.d2i(((JR.i2f(JR.get(this, :height)) * p_scaleY))))])
    end)
  end


  def jm_updateSize(this, p_width, p_height) when is_integer(p_width) and is_integer(p_height) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :width, p_width)
        JR.put(this, :height, p_height)
        JR.put(this, :halfWidth, div(p_width, 2))
        JR.put(this, :halfHeight, div(p_height, 2))
    end)
  end


  def jm_hasEffect(this, p_name) when (is_binary(p_name) or is_nil(p_name)) do
    _ = this
    false
  end


  def jm_usesMultipleDirections(this) do
    _ = this
    false
  end


  def jm_Direction(this) do
    _ = this
    JR.call(this, :jm_directionOrAngle, [])
  end


  def jm_Animation(this) do
    _ = this
    JR.get(this, :animation)
  end


  def jm_directionOrAngle(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_angle = JR.int32(JR.call(this, :jm_Angle, []))
        if JR.call(this, :jm_usesMultipleDirections, []) do
            l_normalized = rem((JR.int32((rem(l_angle, 360)) + 360)), 360)
            throw({:jreturn, rem((div((JR.int32(l_normalized + 22)), 45)), 8)})
        end
        throw({:jreturn, l_angle})
    end)
  end


  def jm_ForceAngle(this) do
    _ = this
    JR.get(this, :forceAngle)
  end


  def jm_animationFrameCount(this) do
    _ = this
    0
  end


  def jm_setAnimationByIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.call(this, :jm_setAnimation, [JR.call(this, :jm_getAnimationFromIndex, [p_index])])
  end


  def jm_getAnimationFromIndex(this, p_index) when is_integer(p_index) do
    _ = this
    JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)
  end


  def jm_getAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    JR.method(fn ->
      _ = this
      _ = nil
        throw({:jexception, JR.exception("RuntimeException", "")})
    end)
  end


  def jm_setAnimation(this, p_animationName) when (is_binary(p_animationName) or is_nil(p_animationName)) do
    _ = this
    false
  end


  def jm_Width(this, p_graphicsCanBeNull) do
    _ = this
    JR.get(this, :width)
  end


  def jm_Height(this, p_graphicsCanBeNull) do
    _ = this
    JR.get(this, :height)
  end


  def jm_addX(this, p_change) when is_number(p_change) do
    p_change = p_change * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :remainderX, (JR.get(this, :remainderX) + p_change))
        l_delta = JR.int32(JR.jround(JR.get(this, :remainderX)))
        JR.put(this, :remainderX, (JR.get(this, :remainderX) - (l_delta * 1.0)))
        JR.put(this, :xP, JR.int32(JR.get(this, :xP) + l_delta))
    end)
  end


  def jm_setX(this, p_x) when is_integer(p_x) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :xP, p_x)
    end)
  end

  def jm_setX(this, p_x) when is_number(p_x) do
    p_x = p_x * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setX, [JR.int32(JR.d2i(p_x))])
    end)
  end



  def jm_addY(this, p_change) when is_number(p_change) do
    p_change = p_change * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :remainderY, (JR.get(this, :remainderY) + p_change))
        l_delta = JR.int32(JR.jround(JR.get(this, :remainderY)))
        JR.put(this, :remainderY, (JR.get(this, :remainderY) - (l_delta * 1.0)))
        JR.put(this, :yP, JR.int32(JR.get(this, :yP) + l_delta))
    end)
  end


  def jm_setY(this, p_y) when is_integer(p_y) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :yP, p_y)
    end)
  end

  def jm_setY(this, p_y) when is_number(p_y) do
    p_y = p_y * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_setY, [JR.int32(JR.d2i(p_y))])
    end)
  end



  def jm_X(this) do
    _ = this
    JR.get(this, :xP)
  end


  def jm_Y(this) do
    _ = this
    JR.get(this, :yP)
  end


  def jm_AngleToObject(this, p_other) do
    _ = this
    JR.call(this, :jm_AngleToPosition, [JR.call(p_other, :jm_CenterX, []), JR.call(p_other, :jm_CenterY, [])])
  end


  def jm_AngleToPosition(this, p_x, p_y) when is_integer(p_x) and is_integer(p_y) do
    _ = this
    JR.int32(JR.jround(((:math.atan2(JR.int32(p_y - JR.call(this, :jm_CenterY, [])), JR.int32(p_x - JR.call(this, :jm_CenterX, [])))) * (180.0 / :math.pi()))))
  end


  def jm_BoundingBoxLeft(this) do
    _ = this
    JR.call(this, :jm_X, [])
  end


  def jm_BoundingBoxBottom(this) do
    _ = this
    JR.call(this, :jm_Y2, [])
  end


  def jm_BoundingBoxTop(this) do
    _ = this
    JR.call(this, :jm_Y, [])
  end


  def jm_XFromAngleAndDistance(this, p_degrees, p_distance) when is_number(p_degrees) and is_number(p_distance) do
    p_degrees = p_degrees * 1.0
    p_distance = p_distance * 1.0
    _ = this
    ((JR.call(this, :jm_CenterX, []) * 1.0) + (p_distance * :math.cos(((p_degrees) * (:math.pi() / 180.0)))))
  end


  def jm_YFromAngleAndDistance(this, p_degrees, p_distance) when is_number(p_degrees) and is_number(p_distance) do
    p_degrees = p_degrees * 1.0
    p_distance = p_distance * 1.0
    _ = this
    ((JR.call(this, :jm_CenterY, []) * 1.0) + (p_distance * :math.sin(((p_degrees) * (:math.pi() / 180.0)))))
  end


  def jm_BoundingBoxCenterX(this) do
    _ = this
    JR.call(this, :jm_CenterX, [])
  end


  def jm_BoundingBoxCenterY(this) do
    _ = this
    JR.call(this, :jm_CenterY, [])
  end


  def jm_BoundingBoxRight(this) do
    _ = this
    JR.call(this, :jm_X2, [])
  end


  def jm_ScaleX(this) do
    _ = this
    JR.get(this, :scaleX)
  end


  def jm_ScaleY(this) do
    _ = this
    JR.get(this, :scaleY)
  end


  def jm_collisionParts(this) do
    _ = this
    (if ((JR.get(this, :animation) >= 0) && (JR.get(this, :animation) < JR.alength(JR.get(this, :animationParts)))), do: JR.aget(JR.get(this, :animationParts), JR.get(this, :animation)), else: JR.get(this, :centeredParts))
  end


  def jm_intersectsCenteredParts(this, p_box) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        if ((JR.get(this, :scaleX) == 0.0) || (JR.get(this, :scaleY) == 0.0)) do
            throw({:jreturn, false})
        end
        l_cx = JR.fdiv((((JR.add(JR.call(p_box, :jm_X, []), (JR.get(p_box, :width) * 0.5)) - (JR.get(p_box, :boxOriginX) * JR.jabs(JR.get(p_box, :scaleX)))) - JR.call(this, :jm_X, []))), JR.get(this, :scaleX))
        l_cy = JR.fdiv((((JR.add(JR.call(p_box, :jm_Y, []), (JR.get(p_box, :height) * 0.5)) - (JR.get(p_box, :boxOriginY) * JR.jabs(JR.get(p_box, :scaleY)))) - JR.call(this, :jm_Y, []))), JR.get(this, :scaleY))
        l_halfWidth = JR.jabs(JR.fdiv((JR.get(p_box, :width) * 0.5), JR.get(this, :scaleX)))
        l_halfHeight = JR.jabs(JR.fdiv((JR.get(p_box, :height) * 0.5), JR.get(this, :scaleY)))
        JR.jforeach(JR.call(this, :jm_collisionParts, []), fn jitem -> JR.lset(f, :vertices, jitem) end, fn ->
            JR.lset(f, :separated, false)
            JR.lset(f, :edge, -4)
            JR.jfor(fn -> (JR.lget(f, :edge) < JR.alength(JR.lget(f, :vertices))) end, fn -> JR.lset(f, :edge, JR.int32(JR.lget(f, :edge) + 2)) end, fn ->
                l_next = (if (JR.int32(JR.lget(f, :edge) + 2) == JR.alength(JR.lget(f, :vertices))), do: 0, else: JR.int32(JR.lget(f, :edge) + 2))
                l_nx = (if (JR.lget(f, :edge) < 0), do: (((if (JR.lget(f, :edge) == -4), do: 1, else: 0)) * 1.0), else: (JR.aget(JR.lget(f, :vertices), JR.int32(l_next + 1)) - JR.aget(JR.lget(f, :vertices), JR.int32(JR.lget(f, :edge) + 1))))
                l_ny = (if (JR.lget(f, :edge) < 0), do: (((if (JR.lget(f, :edge) == -2), do: 1, else: 0)) * 1.0), else: (JR.aget(JR.lget(f, :vertices), JR.lget(f, :edge)) - JR.aget(JR.lget(f, :vertices), l_next)))
                if ((l_nx == 0.0) && (l_ny == 0.0)) do
                    throw(:jcontinue)
                end
                l_radius = JR.add((l_halfWidth * abs(l_nx)), (l_halfHeight * abs(l_ny)))
                JR.lset(f, :min, J.Double.jstatic_POSITIVE_INFINITY())
                JR.lset(f, :max, J.Double.jstatic_NEGATIVE_INFINITY())
                JR.lset(f, :point, 0)
                JR.jfor(fn -> (JR.lget(f, :point) < JR.alength(JR.lget(f, :vertices))) end, fn -> JR.lset(f, :point, JR.int32(JR.lget(f, :point) + 2)) end, fn ->
                    l_distance = ((((JR.aget(JR.lget(f, :vertices), JR.lget(f, :point)) - l_cx)) * l_nx) + (((JR.aget(JR.lget(f, :vertices), JR.int32(JR.lget(f, :point) + 1)) - l_cy)) * l_ny))
                    JR.lset(f, :min, min(JR.lget(f, :min), l_distance))
                    JR.lset(f, :max, max(JR.lget(f, :max), l_distance))
                end)
                if ((JR.lget(f, :min) > l_radius) || (JR.lget(f, :max) < -l_radius)) do
                    JR.lset(f, :separated, true)
                    throw(:jbreak)
                end
            end)
            if !JR.lget(f, :separated) do
                throw({:jreturn, true})
            end
        end)
        throw({:jreturn, false})
    end)
  end


  def jm_rotateAboutOrigin(this, p_originX, p_originY) when is_number(p_originX) and is_number(p_originY) do
    p_originX = p_originX * 1.0
    p_originY = p_originY * 1.0
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :centerAtOrigin, true)
        l_radians = ((JR.call(this, :jm_Angle, [])) * (:math.pi() / 180.0))
        l_cosine = :math.cos(l_radians)
        l_sine = :math.sin(l_radians)
        l_x = (((JR.get(this, :width) * 1.0) * 0.5) - p_originX)
        l_y = (((JR.get(this, :height) * 1.0) * 0.5) - p_originY)
        JR.put(this, :boxOriginX, (((JR.get(this, :width) * 1.0) * 0.5) - (((l_x * l_cosine) - (l_y * l_sine)))))
        JR.put(this, :boxOriginY, (((JR.get(this, :height) * 1.0) * 0.5) - (((l_x * l_sine) + (l_y * l_cosine)))))
    end)
  end


  def jm_CenterX(this) do
    _ = this
    (if JR.get(this, :centerAtOrigin), do: JR.call(this, :jm_X, []), else: JR.int32(JR.int32(JR.call(this, :jm_X, []) + div(JR.get(this, :width), 2)) - JR.int32(JR.d2i((((JR.get(this, :width) * 1.0) * JR.get(this, :maskAnchorX)))))))
  end


  def jm_CenterY(this) do
    _ = this
    (if JR.get(this, :centerAtOrigin), do: JR.call(this, :jm_Y, []), else: JR.int32(JR.int32(JR.call(this, :jm_Y, []) + div(JR.get(this, :height), 2)) - JR.int32(JR.d2i((((JR.get(this, :height) * 1.0) * JR.get(this, :maskAnchorY)))))))
  end


  def jm_X2(this) do
    _ = this
    JR.int32(JR.get(this, :xP) + JR.get(this, :width))
  end


  def jm_Y2(this) do
    _ = this
    JR.int32(JR.get(this, :yP) + JR.get(this, :height))
  end


  def jm_PointX(this, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :adjustedAngle, JR.int32(JR.get(this, :angleP)))
        JR.jwhile(fn -> (JR.lget(f, :adjustedAngle) > 359) end, fn ->
            JR.lset(f, :adjustedAngle, JR.int32(JR.lget(f, :adjustedAngle) - 360))
        end)
        JR.jwhile(fn -> (JR.lget(f, :adjustedAngle) < 0) end, fn ->
            JR.lset(f, :adjustedAngle, JR.int32(JR.lget(f, :adjustedAngle) + 360))
        end)
        l_x = JR.divide(JR.int32(((JR.call(JR.get(this, :noDecimalTrigTable), :jm_cos, [JR.lget(f, :adjustedAngle)]) * (((JR.call(p_point, :jm_getX, []) - JR.get(this, :halfWidth)) - (div(JR.get(this, :halfWidth), 2))))))), JR.get(JR.get(this, :noDecimalTrigTable), :SCALE))
        throw({:jreturn, JR.int32((JR.add((JR.i2f(JR.get(this, :xP)) + ((JR.i2f(l_x) * JR.get(this, :offsetX)))), JR.call(JR.get(this, :offsetBehavior), :jm_PointX, [JR.get(this, :halfWidth)]))))})
    end)
  end


  def jm_PointY(this, p_point) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.lset(f, :adjustedAngle, JR.int32(JR.get(this, :angleP)))
        JR.jwhile(fn -> (JR.lget(f, :adjustedAngle) > 359) end, fn ->
            JR.lset(f, :adjustedAngle, JR.int32(JR.lget(f, :adjustedAngle) - 360))
        end)
        JR.jwhile(fn -> (JR.lget(f, :adjustedAngle) < 0) end, fn ->
            JR.lset(f, :adjustedAngle, JR.int32(JR.lget(f, :adjustedAngle) + 360))
        end)
        if (JR.call(p_point, :jm_getX, []) > JR.get(this, :halfWidth)) do
            JR.lset(f, :y, JR.divide(JR.int32(((JR.call(JR.get(this, :noDecimalTrigTable), :jm_sin, [JR.lget(f, :adjustedAngle)]) * ((JR.call(p_point, :jm_getY, []) - (div(JR.get(this, :halfHeight), 2))))))), JR.get(JR.get(this, :noDecimalTrigTable), :SCALE)))
            throw({:jreturn, JR.int32((JR.add((JR.i2f(JR.get(this, :yP)) + ((JR.i2f(JR.lget(f, :y)) * JR.get(this, :offsetY)))), JR.call(JR.get(this, :offsetBehavior), :jm_PointY, [JR.get(this, :halfHeight)]))))})
        else
            JR.lset(f, :y, JR.divide(JR.int32(((JR.call(JR.get(this, :noDecimalTrigTable), :jm_sin, [JR.lget(f, :adjustedAngle)]) * -((JR.call(p_point, :jm_getY, []) - (div(JR.get(this, :halfHeight), 2))))))), JR.get(JR.get(this, :noDecimalTrigTable), :SCALE)))
            throw({:jreturn, JR.int32((JR.add((JR.i2f(JR.get(this, :yP)) + ((JR.i2f(JR.lget(f, :y)) * JR.get(this, :offsetY)))), JR.call(JR.get(this, :offsetBehavior), :jm_PointY, [JR.get(this, :halfHeight)]))))})
        end
    end)
  end


  def jm_setAngle(this, p_angle) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.put(this, :angleP, p_angle)
    end)
  end


  def jm_setAngle(this, p_angle, p_gameLayer) when is_integer(p_angle) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.put(this, :updateSinceSetAngle, false)
        JR.lset(f, :adjustedAngle, p_angle)
        JR.jwhile(fn -> (JR.int32(JR.lget(f, :adjustedAngle)) > 359) end, fn ->
            JR.lset(f, :adjustedAngle, JR.int16(JR.int32(JR.int32(JR.lget(f, :adjustedAngle)) - 360)))
        end)
        JR.jwhile(fn -> (JR.int32(JR.lget(f, :adjustedAngle)) < 0) end, fn ->
            JR.lset(f, :adjustedAngle, JR.int16(JR.int32(JR.int32(JR.lget(f, :adjustedAngle)) + 360)))
        end)
        l_change = JR.int16((JR.int32(JR.lget(f, :adjustedAngle) - JR.get(this, :angleP))))
        JR.put(this, :angleP, JR.lget(f, :adjustedAngle))
        JR.call(p_gameLayer, :jm_setRotation, [l_change])
    end)
  end


  def jm_Angle(this, p_gameLayer) do
    _ = this
    JR.get(this, :angleP)
  end


  def jm_Angle(this) do
    _ = this
    JR.get(this, :angleP)
  end


  def jm_Variable(this, p_value) when is_integer(p_value) do
    _ = this
    p_value
  end

  def jm_Variable(this, p_value) when is_number(p_value) do
    p_value = JR.f32(p_value)
    _ = this
    p_value
  end



  def jm_VariableChildCount(this, p_array) do
    cond do
      JR.array_code(p_array) == "I" -> jm_VariableChildCount___3I(this, p_array)
      true -> jm_VariableChildCount___3LString_2(this, p_array)
    end
  end

  # Java overload VariableChildCount(ArrayType array) has the guards of an earlier clause: that clause picks it by the argument classes

  def jm_VariableChildCount___3I(this, p_array) do
    _ = this
    JR.alength(p_array)
  end

  def jm_VariableChildCount___3LString_2(this, p_array) do
    _ = this
    JR.alength(p_array)
  end



  def jm_ObjectName(this) do
    _ = this
    JR.get(this, :name)
  end


  def jm_reset(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        nil
    end)
  end


  def jm_getBehavior(this, p_index) when is_integer(p_index) do
    _ = this
    JR.aget(JR.get(this, :behaviorArray), p_index)
  end


  def jm_toShortString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_gdObjectStrings = GDObjectStrings.jm_getInstance()
        l_positionStrings = PositionStrings.jm_getInstance()
        l_commonLabels = CommonLabels.jm_getInstance()
        l_stringBuilder = StringMaker.jnew()
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(l_gdObjectStrings, :GDOBJECT)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COLON)]), :jm_append, [JR.get(this, :name)]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(l_positionStrings, :X_LABEL)]), :jm_appendint, [JR.get(this, :xP)]), :jm_append, [JR.get(l_positionStrings, :Y_LABEL)]), :jm_appendint, [JR.get(this, :yP)]), :jm_append, [JR.get(l_commonLabels, :WIDTH_LABEL)]), :jm_appendint, [JR.get(this, :width)]), :jm_append, [JR.get(l_commonLabels, :HEIGHT_LABEL)]), :jm_appendint, [JR.get(this, :height)]), :jm_toString, [])})
    end)
  end


  def jm_toString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        l_commonSeps = CommonSeps.jm_getInstance()
        l_graphicsStrings = GraphicsStrings.jm_getInstance()
        l_positionStrings = PositionStrings.jm_getInstance()
        l_commonLabels = CommonLabels.jm_getInstance()
        l_gdObjectStrings = GDObjectStrings.jm_getInstance()
        l_stringBuilder = StringMaker.jnew()
        throw({:jreturn, JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(JR.call(l_stringBuilder, :jm_append, [JR.get(l_gdObjectStrings, :GDOBJECT)]), :jm_append, [JR.get(CommonSeps.jm_getInstance(), :COLON)]), :jm_append, [JR.get(this, :name)]), :jm_appendint, [JR.call(this, :jm_hashCode, [])]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(l_positionStrings, :X_LABEL)]), :jm_appendint, [JR.get(this, :xP)]), :jm_append, [JR.get(l_positionStrings, :Y_LABEL)]), :jm_appendint, [JR.get(this, :yP)]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(l_positionStrings, :Z_LABEL)]), :jm_appendint, [JR.get(this, :zOrder)]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(l_commonLabels, :WIDTH_LABEL)]), :jm_appendint, [JR.get(this, :width)]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(l_commonLabels, :HEIGHT_LABEL)]), :jm_appendint, [JR.get(this, :height)]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(l_commonLabels, :WIDTH_LABEL)]), :jm_appendint, [JR.get(this, :halfWidth)]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(l_commonLabels, :HEIGHT_LABEL)]), :jm_appendint, [JR.get(this, :halfHeight)]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(l_graphicsStrings, :ANIMATION)]), :jm_appendint, [JR.get(this, :animation)]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(l_graphicsStrings, :ANGLE)]), :jm_append, [JR.get(l_commonSeps, :COLON)]), :jm_appendint, [JR.int32(JR.get(this, :angleP))]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(l_graphicsStrings, :MOVEMENT_ANGLE)]), :jm_append, [JR.get(l_commonSeps, :COLON)]), :jm_appendint, [JR.get(this, :movement_angle)]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(l_graphicsStrings, :ROTATION)]), :jm_append, [JR.get(l_commonSeps, :COLON)]), :jm_appendfloat, [JR.get(this, :rotationP)]), :jm_append, [JR.get(l_commonSeps, :SPACE)]), :jm_append, [JR.get(l_graphicsStrings, :OPACITY)]), :jm_append, [JR.get(l_commonSeps, :COLON)]), :jm_appendfloat, [JR.get(this, :opacity)]), :jm_toString, [])})
    end)
  end
end


