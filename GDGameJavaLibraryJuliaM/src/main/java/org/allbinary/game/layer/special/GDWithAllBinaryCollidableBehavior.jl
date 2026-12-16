#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
# java-import org.allbinary.game.collision.CollidableBaseBehavior
# java-import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.game.identification.GroupInterface
# java-import org.allbinary.game.layer.CollidableCompositeLayer
# java-import org.allbinary.game.layout.GDNode
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil

# extends CollidableBaseBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDWithAllBinaryCollidableBehavior <: JObject
    conditionWIthGroupActions::Any
    IS_COLLISION_pGDWithAllBinaryCollidableBehavior::Any
    GDWithAllBinaryCollidableBehavior() = new(nothing, nothing)
end


function initFieldsGDWithAllBinaryCollidableBehavior(this::GDWithAllBinaryCollidableBehavior)
    
    this.IS_COLLISION_pGDWithAllBinaryCollidableBehavior = "isCollision"
    nothing
end


function initGDWithAllBinaryCollidableBehavior(this::GDWithAllBinaryCollidableBehavior, collidableBehavior::jOverloadType(:GDConditionWithGroupActions), collidable)
        jInitBase(:CollidableBaseBehavior, this, collidable)
        initFieldsGDWithAllBinaryCollidableBehavior(this)
        this.conditionWIthGroupActions = collidableBehavior
        nothing
end

function newGDWithAllBinaryCollidableBehavior(collidableBehavior::jOverloadType(:GDConditionWithGroupActions), collidable)
    initializeJavaClass(GDWithAllBinaryCollidableBehavior)
    this = GDWithAllBinaryCollidableBehavior()
    initGDWithAllBinaryCollidableBehavior(this, collidableBehavior, collidable)
    this
end


function isCollision(this::GDWithAllBinaryCollidableBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collisionLayer::jOverloadType(:CollidableCompositeLayer))
        local gdWithAllBinaryCollidableBehavior = ((AllBinary.getCollidableInferface(collisionLayer)))
        if AllBinary.size(gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList) > (0 % Int32)
            if AllBinary.getGroupInterface(ownerLayer)[(0 % Int32) + 1] != AllBinary.getGroupInterface(collisionLayer)[(0 % Int32) + 1]
                if ownerLayer !== collisionLayer
                    return jSuperInvoke(AllBinary.isCollision, CollidableBaseBehavior, this, ownerLayer, collisionLayer)
                end
            end
        else
            nothing
        end
        return false
end


function collide(this::GDWithAllBinaryCollidableBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collisionLayer::jOverloadType(:CollidableCompositeLayer))
        if AllBinary.isDestroyed(((collisionLayer)))
            return
        end
        if AllBinary.isDestroyed(((ownerLayer)))
            return
        end
        if AllBinary.size(this.conditionWIthGroupActions.groupWithActionsList) > (0 % Int32)
            local groupInterfaceArray = AllBinary.getGroupInterface(collisionLayer)
            local size::Int32 = jArrayLength(groupInterfaceArray)
            local indexOfGroup::Int32 = Int32(0)
            local node = nothing
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                indexOfGroup = AllBinary.indexOf(this.conditionWIthGroupActions.groupWithActionsList, groupInterfaceArray[index + 1])
                if indexOfGroup >= (0 % Int32)
                    node = ((AllBinary.get(this.conditionWIthGroupActions.actionForGroupsList, indexOfGroup)))
                    local tempGameLayerUtil = AllBinary.getInstance(TempGameLayerUtil)
                    AllBinary.clear(tempGameLayerUtil)
                    tempGameLayerUtil.gameLayerArray[(0 % Int32) + 1] = ownerLayer
                    tempGameLayerUtil.gameLayerArray[(1 % Int32) + 1] = collisionLayer
                    AllBinary.clear2(tempGameLayerUtil)
                end
                finally
                    index += Int32(1)
                end
                end
            end
        else
            nothing
        end
        nothing
end


function isCollisionInterface(this::GDWithAllBinaryCollidableBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableInterfaceCompositeInterface))
        AllBinary.log(ForcedLogUtil, "No Longer Used", this)
        return false
end


function collideInterface(this::GDWithAllBinaryCollidableBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableInterfaceCompositeInterface))
        AllBinary.log(ForcedLogUtil, "No Longer Used", this)
        nothing
end


function toString(this::GDWithAllBinaryCollidableBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collisionLayer::jOverloadType(:CollidableCompositeLayer), stringBuilder::jOverloadType(:StringMaker))
        local stringUtil = AllBinary.getInstance(StringUtil)
        local size::Int32 = jArrayLength(AllBinary.getGroupInterface(ownerLayer))
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.append(stringBuilder, AllBinary.toString(stringUtil, AllBinary.getGroupInterface(ownerLayer)[index + 1]))
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.append(stringBuilder, " != ")
        size = jArrayLength(AllBinary.getGroupInterface(collisionLayer))
        let
            index = (0 % Int32)
            while index < size
            try
            AllBinary.append(stringBuilder, AllBinary.toString(stringUtil, AllBinary.getGroupInterface(collisionLayer)[index + 1]))
            finally
                index += Int32(1)
            end
            end
        end
        return AllBinary.toString(stringBuilder)
end

