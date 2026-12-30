# Generated Code Do Not Modify
# package org.allbinary.game.canvas.GDPlatformMotion

defmodule GDPlatformMotion_Body do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: JObject
  def jstatic_method?(_, _), do: false

  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :controls, nil)
    JR.put(this, :vx, 0.0)
    JR.put(this, :vy, 0.0)
    JR.put(this, :remainderX, 0.0)
    JR.put(this, :remainderY, 0.0)
    JR.put(this, :grounded, false)
    JR.put(this, :footOrigin, false)
    JR.put(this, :graceMillis, 0)
    JR.put(this, :remainingMillis, 0)
    JR.put(this, :initialStep, false)
    JR.put(this, :paused, false)
    JR.put(this, :canJump, false)
    JR.put(this, :jump, false)
    JR.put(this, :jumpHeld, false)
    JR.put(this, :touchJumpHeld, false)
    JR.put(this, :jumpSpeed, 0.0)
    JR.put(this, :customJumpSpeed, false)
    JR.put(this, :evaluator, false)
    JR.put(this, :customSustain, false)
    JR.put(this, :gravity, 0.0)
    JR.put(this, :maxFall, 0.0)
    JR.put(this, :customGravity, false)
    JR.put(this, :customMaxFall, false)
    JR.put(this, :flightTime, 0.0)
    JR.put(this, :flightSpeed, 0.0)
    JR.put(this, :flightSustain, 0.0)
    JR.put(this, :sustainLeft, 0.0)
    JR.put(this, :sustainDuration, 0.0)
    JR.put(this, :diving, false)
    JR.put(this, :requestDive, false)
    JR.put(this, :dashHeld, false)
    JR.put(this, :dashing, false)
    JR.put(this, :dashReady, false)
    JR.put(this, :facing, 0)
    JR.put(this, :dashTime, 0.0)
    JR.put(this, :dashInitial, 0.0)
    JR.put(this, :dashAcceleration, 0.0)
    JR.put(this, :dashMax, 0.0)
    JR.put(this, :dashGravity, 0.0)
    JR.put(this, :minDuration, 0.0)
    JR.put(this, :maxDuration, 0.0)
    JR.put(this, :diveSpeed, 0.0)
    JR.put(this, :diveGravity, 0.0)
    JR.put(this, :diveLimit, 0.0)
    JR.put(this, :move, 0)
    JR.put(this, :speedLimit, 0.0)
    JR.put(this, :maxSpeed, 0.0)
    JR.put(this, :ignoreControls, false)
    JR.put(this, :jumpThrough, false)
    JR.put(this, :climbing, false)
    JR.put(this, :grabLadder, false)
    JR.put(this, :climb, 0)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :controls, JR.anew(0, nil))
        
        
        
        
        
        
        JR.put(this, :graceMillis, -1)
        
        JR.put(this, :initialStep, true)
        
        JR.put(this, :canJump, true)
        
        
        
        
        
        
        
        JR.put(this, :gravity, 1000.0)
        JR.put(this, :maxFall, 700.0)
        
        
        
        
        
        
        
        
        
        
        
        JR.put(this, :dashReady, true)
        JR.put(this, :facing, 1)
        
        
        
        
        
        
        
        
        
        
        
        JR.put(this, :speedLimit, (-1 * 1.0))
        
        
        
        
        
        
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
end


