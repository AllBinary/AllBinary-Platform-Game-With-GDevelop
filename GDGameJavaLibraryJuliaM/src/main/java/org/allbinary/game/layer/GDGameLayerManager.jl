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
# package org.allbinary.game.layer
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellType
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
# java-import org.allbinary.media.graphics.geography.map.GeographicMapEventHandler
# java-interfaces GDGameLayerManager GeographicMapCompositeInterface

# extends AllBinaryGameLayerManager: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDGameLayerManager <: JObject
    geographicMapInterfaceArray_pGDGameLayerManager::Any
    geographicMapCellTypeArray_pGDGameLayerManager::Any
    layout::Int32
    GDGameLayerManager() = new(nothing, nothing, Int32(0))
end

const GDGameLayerManager_MAX_LEVELValue = Ref{Any}(nothing)
const GDGameLayerManager_MAX_LEVELSet = Ref(false)
function staticGet_MAX_LEVEL(::Type{GDGameLayerManager})
    if !GDGameLayerManager_MAX_LEVELSet[]
        GDGameLayerManager_MAX_LEVELSet[] = true
        GDGameLayerManager_MAX_LEVELValue[] = (7 % Int32)
    end
    GDGameLayerManager_MAX_LEVELValue[]
end
function staticSet_MAX_LEVEL(::Type{GDGameLayerManager}, value)
    GDGameLayerManager_MAX_LEVELSet[] = true
    GDGameLayerManager_MAX_LEVELValue[] = value
end

function initFieldsGDGameLayerManager(this::GDGameLayerManager)
    this.geographicMapInterfaceArray_pGDGameLayerManager = staticGet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(BasicGeographicMap)
    this.geographicMapCellTypeArray_pGDGameLayerManager = staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(GeographicMapCellType)
    this.layout = (0 % Int32)
    nothing
end


function initGDGameLayerManager(this::GDGameLayerManager, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor), gameInfo::jOverloadType(:GameInfo))
        jInitBase(:AllBinaryGameLayerManager, this, backgroundBasicColor, foregroundBasicColor, gameInfo)
        initFieldsGDGameLayerManager(this)
        nothing
end

function newGDGameLayerManager(backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor), gameInfo::jOverloadType(:GameInfo))
    initializeJavaClass(GDGameLayerManager)
    this = GDGameLayerManager()
    initGDGameLayerManager(this, backgroundBasicColor, foregroundBasicColor, gameInfo)
    this
end


function remove(this::GDGameLayerManager, layerInterface::jOverloadType(:AllBinaryLayer))
        if layerInterface === nothing
            AllBinary.putF(this.logUtil, "Remove: null", this, "remove")
            return
        end
        jSuperInvoke(AllBinary.remove, AllBinaryGameLayerManager, this, layerInterface)
        nothing
end


function getGeographicMapInterface(this::GDGameLayerManager)
        return this.geographicMapInterfaceArray_pGDGameLayerManager
end


function setGeographicMapInterface(this::GDGameLayerManager, geographicMapInterfaceArray)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, jAdd(commonStrings.START, this), this, commonStrings.PROCESS)
        this.geographicMapInterfaceArray_pGDGameLayerManager = geographicMapInterfaceArray
        this.geographicMapCellTypeArray_pGDGameLayerManager = jNewArray(Any, jArrayLength(this.geographicMapInterfaceArray_pGDGameLayerManager), nothing)
        local geographicMapEventHandler = AllBinary.getInstance(GeographicMapEventHandler)
        AllBinary.fireEvent(geographicMapEventHandler)
        AllBinary.removeAllListeners(geographicMapEventHandler)
        nothing
end


function geographicMapCellTypeArray(this::GDGameLayerManager)
        return this.geographicMapCellTypeArray_pGDGameLayerManager
end

