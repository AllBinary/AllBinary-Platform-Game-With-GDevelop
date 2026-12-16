#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.input
# java-import org.allbinary.game.input.event.DownKeyEventListenerInterface
# java-import org.allbinary.game.input.event.UpKeyEventListenerInterface
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.util.BasicArrayList
# java-interfaces PlayerInput DownKeyEventListenerInterface UpKeyEventListenerInterface

# extends PlayerGameInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PlayerInput <: JObject
    keyEventList_pPlayerInput::Any
    removalKeyEventList_pPlayerInput::Any
    PlayerInput() = new(nothing, nothing)
end


function initFieldsPlayerInput(this::PlayerInput)
    
    
    nothing
end


function initPlayerInput(this::PlayerInput, keyEventList::jOverloadType(:BasicArrayList), removalKeyEventList::jOverloadType(:BasicArrayList), gameKeyEventList::jOverloadType(:BasicArrayList), removalGameKeyEventList::jOverloadType(:BasicArrayList), playerInputId)
        jInitBase(:PlayerGameInput, this, gameKeyEventList, removalGameKeyEventList, playerInputId)
        initFieldsPlayerInput(this)
        this.keyEventList_pPlayerInput = keyEventList
        this.removalKeyEventList_pPlayerInput = removalKeyEventList
        nothing
end

function newPlayerInput(keyEventList::jOverloadType(:BasicArrayList), removalKeyEventList::jOverloadType(:BasicArrayList), gameKeyEventList::jOverloadType(:BasicArrayList), removalGameKeyEventList::jOverloadType(:BasicArrayList), playerInputId)
    initializeJavaClass(PlayerInput)
    this = PlayerInput()
    initPlayerInput(this, keyEventList, removalKeyEventList, gameKeyEventList, removalGameKeyEventList, playerInputId)
    this
end


function onDownKey(this::PlayerInput, keyInteger::jOverloadType(:Integer))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        if AllBinary.intValue(keyInteger) > (0 % Int32)
            AllBinary.addKey(this, keyInteger)
        else
            nothing
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onUpKeyEvent(this::PlayerInput, keyInteger::jOverloadType(:Integer))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        if AllBinary.intValue(keyInteger) > (0 % Int32)
            AllBinary.addKeyForRemoval(this, keyInteger)
        else
            nothing
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function addKey(this::PlayerInput, keyInteger::jOverloadType(:Integer))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        if this.isRemoveDuplicateKeyPresses && AllBinary.contains(this.keyEventList_pPlayerInput, keyInteger)
            return
        end
        if keyInteger !== nothing
            AllBinary.add(this.keyEventList_pPlayerInput, keyInteger)
        else
            AllBinary.putF(this.logUtil, "Danger Passed Null KeyEvent", this, this.commonStrings.ADD)
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function addKeyForRemoval(this::PlayerInput, keyInteger::jOverloadType(:Integer))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.add(this.removalKeyEventList_pPlayerInput, keyInteger)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function isKeyForRemoval(this::PlayerInput, keyInteger::jOverloadType(:Integer))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        return AllBinary.contains(this.removalKeyEventList_pPlayerInput, keyInteger)
        finally
            Base.unlock(jLock)
        end
    end
end


function clear(this::PlayerInput)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        jSuperInvoke(AllBinary.clear, PlayerGameInput, this)
        AllBinary.clear(this.keyEventList_pPlayerInput)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function removeNonAIInputGameKeyEvents(this::PlayerInput)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        jSuperInvoke(AllBinary.removeNonAIInputGameKeyEvents, PlayerGameInput, this)
        local list = this.keyEventList_pPlayerInput
        let
            local index::Int32 = AllBinary.size(list)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.removeAt(list, index)
            finally
            end
            end
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function update(this::PlayerInput)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        jSuperInvoke(AllBinary.update, PlayerGameInput, this)
        local removeList = this.removalKeyEventList_pPlayerInput
        local list = this.keyEventList_pPlayerInput
        local size::Int32 = AllBinary.size(removeList)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            local anyType = removeList.objectArray[index + 1]
            let
                local index2::Int32 = AllBinary.size(list)
                while (index2 -= Int32(1)) >= (0 % Int32)
                try
                if list.objectArray[index2 + 1] == anyType
                    AllBinary.removeAt(list, index2)
                end
                finally
                end
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.clear(removeList)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end

