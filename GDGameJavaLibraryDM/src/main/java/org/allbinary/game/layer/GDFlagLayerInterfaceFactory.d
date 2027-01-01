/*
 * 
 * To change this template, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
module org_allbinary_game_layer_GDFlagLayerInterfaceFactory;

import jall;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_BasicAnimationInterfaceFactoryInterface;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_animation_NullRotationAnimationFactory;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_special_GDConditionWithGroupActions;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_graphics_RectangleFactory;
static import org_allbinary_layer_AllBinaryLayer;
static import org_allbinary_layer_LayerInterfaceFactoryInterface;
static import org_allbinary_logic_string_StringUtil;
static import org_allbinary_util_ABHashtable;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_allbinary_game_layer_GDGameLayerFactory;
static import org_allbinary_game_layer_GDRotationBehaviorFactory;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;

class GDFlagLayerInterfaceFactory : JObjectBase, org_allbinary_layer_LayerInterfaceFactoryInterface.LayerInterfaceFactoryInterface
{
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias BasicAnimationInterfaceFactoryInterface = org_allbinary_animation_BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias NullRotationAnimationFactory = org_allbinary_animation_NullRotationAnimationFactory.NullRotationAnimationFactory;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GDConditionWithGroupActions = org_allbinary_game_layer_special_GDConditionWithGroupActions.GDConditionWithGroupActions;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias RectangleFactory = org_allbinary_graphics_RectangleFactory.RectangleFactory;
    alias AllBinaryLayer = org_allbinary_layer_AllBinaryLayer.AllBinaryLayer;
    alias LayerInterfaceFactoryInterface = org_allbinary_layer_LayerInterfaceFactoryInterface.LayerInterfaceFactoryInterface;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    alias ABHashtable = org_allbinary_util_ABHashtable.ABHashtable;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias GDGameLayerFactory = org_allbinary_game_layer_GDGameLayerFactory.GDGameLayerFactory;
    alias GDRotationBehaviorFactory = org_allbinary_game_layer_GDRotationBehaviorFactory.GDRotationBehaviorFactory;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    private int index = 0; alias index_jfield = index;
    private static __gshared GDFlagLayerInterfaceFactory jcell_instance;
    private static ref GDFlagLayerInterfaceFactory instance() { jclinit(); return jcell_instance; }
    enum string NAME = "GDFlagLayerInterfaceFactory";
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDFlagLayerInterfaceFactory();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDFlagLayerInterfaceFactory()
{
    this.logUtil = LogUtil.getInstance();
}
    

    static GDFlagLayerInterfaceFactory getInstance()
    {
        return GDFlagLayerInterfaceFactory.instance;
    }
    

    this()
    {
        this.jfields_GDFlagLayerInterfaceFactory();
    }
    

    AllBinaryLayer getNextInstance(ABHashtable hashtable, int x, int y, int z)
    {
        BasicArrayList gameLayerList = new BasicArrayListD();
        BasicArrayList gameLayerDestroyedList = new BasicArrayListD();
        BasicArrayList behaviorList = new BasicArrayListD();
        Group[] groupInterface = jtyped(cast(Group[])[]);
        AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray = jtyped(cast(AnimationInterfaceFactoryInterface[])[NullRotationAnimationFactory.getFactoryInstance()]);
        BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray = jtyped(cast(BasicAnimationInterfaceFactoryInterface[])[NullRotationAnimationFactory.getFactoryInstance()]);
        Rectangle layerInfo = RectangleFactory.SINGLETON;
        Rectangle[][] rectangleArrayOfArrays = RectangleFactory.ARRAY_OF_ARRAYS;
        GDGameLayerFactory gameLayerFactory = new GDGameLayerFactory(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance(), false);
        GDObject gdObject = new GDObject(0, 0, GDFlagLayerInterfaceFactory.NAME, StringUtil.getInstance().EMPTY_STRING);
        gdObject.set(StringUtil.getInstance().EMPTY_STRING, x, y, z);
        GDGameLayer layer = gameLayerFactory.create(-1, GDFlagLayerInterfaceFactory.NAME, gdObject, 0.0f, 0.0f, new GDConditionWithGroupActions());
        layer.setAllBinaryGameLayerManager(jcast!(AllBinaryGameLayerManager)(hashtable.get(AllBinaryGameLayerManager.ID)));
        return layer;
    }
}

