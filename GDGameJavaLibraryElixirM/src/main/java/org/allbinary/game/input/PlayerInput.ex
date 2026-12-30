# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.input

defmodule PlayerInput do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: PlayerGameInput
  def jinterfaces(), do: [DownKeyEventListenerInterface, UpKeyEventListenerInterface]
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_onDownKey), do: J.Integer
  def jparam_type(:jm_onUpKeyEvent), do: J.Integer
  def jparam_type(:jm_addKey), do: J.Integer
  def jparam_type(:jm_addKeyForRemoval), do: J.Integer
  def jparam_type(:jm_isKeyForRemoval), do: J.Integer
  def jparam_type(_), do: nil


  def jdefaults(this) do
    _ = this
    JR.put(this, :keyEventList, nil)
    JR.put(this, :removalKeyEventList, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        
        
    nil
  end


  def jnew(p_keyEventList, p_removalKeyEventList, p_gameKeyEventList, p_removalGameKeyEventList, p_playerInputId) when is_integer(p_playerInputId) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_keyEventList, p_removalKeyEventList, p_gameKeyEventList, p_removalGameKeyEventList, p_playerInputId)
    this
  end

  def jinit(this, p_keyEventList, p_removalKeyEventList, p_gameKeyEventList, p_removalGameKeyEventList, p_playerInputId) when is_integer(p_playerInputId) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        PlayerGameInput.jinit(this, p_gameKeyEventList, p_removalGameKeyEventList, p_playerInputId)
        PlayerInput.jinitfields(this)
        JR.rput(this, :keyEventList, p_keyEventList)
        JR.rput(this, :removalKeyEventList, p_removalKeyEventList)
    end)
  end


  def jm_onDownKey(this, p_keyInteger) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(p_keyInteger, :jm_intValue, []) > 0) do
            JR.call(this, :jm_addKey, [p_keyInteger])
        else
            nil
        end
    end)
  end


  def jm_onUpKeyEvent(this, p_keyInteger) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(p_keyInteger, :jm_intValue, []) > 0) do
            JR.call(this, :jm_addKeyForRemoval, [p_keyInteger])
        else
            nil
        end
    end)
  end


  def jm_addKey(this, p_keyInteger) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.get(this, :isRemoveDuplicateKeyPresses) && JR.call(JR.get(this, :keyEventList), :jm_contains, [p_keyInteger])) do
            throw({:jreturn, nil})
        end
        if (p_keyInteger != nil) do
            JR.call(JR.get(this, :keyEventList), :jm_add, [p_keyInteger])
        else
            JR.call(JR.get(this, :logUtil), :jm_putF, ["Danger Passed Null KeyEvent", this, JR.get(JR.get(this, :commonStrings), :ADD)])
        end
    end)
  end


  def jm_addKeyForRemoval(this, p_keyInteger) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :removalKeyEventList), :jm_add, [p_keyInteger])
    end)
  end


  def jm_isKeyForRemoval(this, p_keyInteger) do
    _ = this
    JR.call(JR.get(this, :removalKeyEventList), :jm_contains, [p_keyInteger])
  end


  def jm_clear(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.scall(PlayerGameInput, :jm_clear, [this])
        JR.call(JR.get(this, :keyEventList), :jm_clear, [])
    end)
  end


  def jm_removeNonAIInputGameKeyEvents(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(PlayerGameInput, :jm_removeNonAIInputGameKeyEvents, [this])
        l_list = JR.get(this, :keyEventList)
        JR.lset(f, :index, JR.call(l_list, :jm_size, []))
        JR.jfor(fn -> (JR.lpreinc(f, :index, -1, :int32) >= 0) end, fn -> nil end, fn ->
            JR.call(l_list, :jm_removeAt, [JR.lget(f, :index)])
        end)
    end)
  end


  def jm_update(this) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        JR.scall(PlayerGameInput, :jm_update, [this])
        l_removeList = JR.get(this, :removalKeyEventList)
        l_list = JR.get(this, :keyEventList)
        l_size = JR.call(l_removeList, :jm_size, [])
        (jloop_n67218 = fn jloop_n67218, l_index ->
          if (l_index < l_size) do
            l_anyType = JR.aget(JR.get(l_removeList, :objectArray), l_index)
            JR.lset(f, :index2, JR.call(l_list, :jm_size, []))
            JR.jfor(fn -> (JR.lpreinc(f, :index2, -1, :int32) >= 0) end, fn -> nil end, fn ->
                if (JR.aget(JR.get(l_list, :objectArray), JR.lget(f, :index2)) == l_anyType) do
                    JR.call(l_list, :jm_removeAt, [JR.lget(f, :index2)])
                end
            end)
            jloop_n67218.(jloop_n67218, JR.int32(l_index + 1))
          end
        end
        jloop_n67218.(jloop_n67218, 0))
        JR.call(l_removeList, :jm_clear, [])
    end)
  end
end


