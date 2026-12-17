# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name GDGameLayerManager
extends AllBinaryGameLayerManager

const jinterfaces_GDGameLayerManager = " GeographicMapCompositeInterface "
const jclassname_GDGameLayerManager = "org.allbinary.game.layer.GDGameLayerManager"
var geographicMapInterfaceArray_pGDGameLayerManager = null
var geographicMapCellTypeArray_pGDGameLayerManager = null
var layout = 0
static var MAX_LEVEL = 7
static func jget_MAX_LEVEL():
    return MAX_LEVEL
static func jset_MAX_LEVEL(value):
    MAX_LEVEL = value
    return value

func jfields_GDGameLayerManager():
    self.geographicMapInterfaceArray_pGDGameLayerManager = BasicGeographicMap.jget_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY()
    self.geographicMapCellTypeArray_pGDGameLayerManager = GeographicMapCellType.jget_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY()
    return self

func jinit_GDGameLayerManager_3(backgroundBasicColor, foregroundBasicColor, gameInfo):
    super.jinit_AllBinaryGameLayerManager_3(backgroundBasicColor, foregroundBasicColor, gameInfo)
    self.jfields_GDGameLayerManager()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func remove_1(layerInterface):
    if (layerInterface == null):
        self.logUtil.putF_3("Remove: null", self, "remove")
        if JThrowable.any_pending and JThrowable.pending != null: return
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.remove_1(layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getGeographicMapInterface_0():
    return self.geographicMapInterfaceArray_pGDGameLayerManager

func setGeographicMapInterface_1(geographicMapInterfaceArray):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs(commonStrings.START) + J.jstr(self)), self, commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.geographicMapInterfaceArray_pGDGameLayerManager = geographicMapInterfaceArray
    self.geographicMapCellTypeArray_pGDGameLayerManager = J.jnewarray(J.jlen(self.geographicMapInterfaceArray_pGDGameLayerManager), null)
    var geographicMapEventHandler = GeographicMapEventHandler.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    geographicMapEventHandler.fireEvent_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    geographicMapEventHandler.removeAllListeners_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func geographicMapCellTypeArray_0():
    return self.geographicMapCellTypeArray_pGDGameLayerManager

