/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
module org_allbinary_game_layer_GDGameLayerFactory;

import jall;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_BasicAnimationInterfaceFactoryInterface;
static import org_allbinary_animation_NullAnimationFactory;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_identification_Group;
static import org_allbinary_game_layer_special_GDConditionWithGroupActions;
static import org_allbinary_game_multiplayer_layer_RemoteInfo;
static import org_allbinary_game_physics_velocity_VelocityProperties;
static import org_allbinary_graphics_PointFactory;
static import org_allbinary_graphics_Rectangle;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_view_ViewPosition;
static import org_allbinary_game_layer_GDAnimationBehaviorBaseFactory;
static import org_allbinary_game_layer_GDGameLayer;

class GDGameLayerFactory : JObjectBase
{
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias BasicAnimationInterfaceFactoryInterface = org_allbinary_animation_BasicAnimationInterfaceFactoryInterface.BasicAnimationInterfaceFactoryInterface;
    alias NullAnimationFactory = org_allbinary_animation_NullAnimationFactory.NullAnimationFactory;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias Group = org_allbinary_game_identification_Group.Group;
    alias GDConditionWithGroupActions = org_allbinary_game_layer_special_GDConditionWithGroupActions.GDConditionWithGroupActions;
    alias RemoteInfo = org_allbinary_game_multiplayer_layer_RemoteInfo.RemoteInfo;
    alias VelocityProperties = org_allbinary_game_physics_velocity_VelocityProperties.VelocityProperties;
    alias PointFactory = org_allbinary_graphics_PointFactory.PointFactory;
    alias Rectangle = org_allbinary_graphics_Rectangle.Rectangle;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias ViewPosition = org_allbinary_view_ViewPosition.ViewPosition;
    alias GDAnimationBehaviorBaseFactory = org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    BasicArrayList behaviorList; alias behaviorList_jfield = behaviorList;
    Group[] groupInterface; alias groupInterface_jfield = groupInterface;
    AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray; alias animationInterfaceFactoryInterfaceArray_jfield = animationInterfaceFactoryInterfaceArray;
    BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray; alias proceduralAnimationInterfaceFactoryInterfaceArray_jfield = proceduralAnimationInterfaceFactoryInterfaceArray;
    Rectangle layerInfo; alias layerInfo_jfield = layerInfo;
    Rectangle[][] rectangleArrayOfArrays; alias rectangleArrayOfArrays_jfield = rectangleArrayOfArrays;
    GDAnimationBehaviorBaseFactory animationBehaviorFactory; alias animationBehaviorFactory_jfield = animationBehaviorFactory;
    BasicArrayList gameLayerList; alias gameLayerList_jfield = gameLayerList;
    BasicArrayList gameLayerDestroyedList; alias gameLayerDestroyedList_jfield = gameLayerDestroyedList;
    bool resetAnimationBehavior; alias resetAnimationBehavior_jfield = resetAnimationBehavior;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameLayerFactory()
{
    this.logUtil = LogUtil.getInstance();
}
    

    this(BasicArrayList gameLayerList, BasicArrayList gameLayerDestroyedList, Group[] groupInterface, BasicArrayList behaviorList, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle layerInfo, Rectangle[][] rectangleArrayOfArrays, GDAnimationBehaviorBaseFactory animationBehaviorFactory, bool resetAnimationBehavior)
    {
        this.jfields_GDGameLayerFactory();
        this.groupInterface = groupInterface;
        this.behaviorList = behaviorList;
        this.animationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceArray;
        this.proceduralAnimationInterfaceFactoryInterfaceArray = proceduralAnimationInterfaceFactoryInterfaceArray;
        this.layerInfo = layerInfo;
        this.rectangleArrayOfArrays = rectangleArrayOfArrays;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.gameLayerList = gameLayerList;
        this.gameLayerDestroyedList = gameLayerDestroyedList;
        this.resetAnimationBehavior = resetAnimationBehavior;
    }
    

    GDGameLayer create(int layoutIndex, string name, GDObject gdObject, float scaleX, float scaleY, GDConditionWithGroupActions collidableBehavior)
    {
        if (!jstring_startsWith(name, gdObject.name_jfield)) {
            string animationName = (cast(int) this.animationInterfaceFactoryInterfaceArray.length > 0 ? jstr(this.animationInterfaceFactoryInterfaceArray[0]) : "empty");
            this.logUtil.put(jstr(new StringMaker().append(name).append(" GDObject name: ").append(gdObject.name_jfield).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(cast(int) this.animationInterfaceFactoryInterfaceArray.length).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(animationName)), this, "create", new JException());
        }
        Rectangle rectangle = new Rectangle(PointFactory.getInstance().ZERO_ZERO, jdoubleToInt((cast(float) (this.layerInfo.getWidth()) * scaleX)), jdoubleToInt((cast(float) (this.layerInfo.getHeight()) * scaleY)));
        gdObject.updateScale(scaleX, scaleY);
        GDGameLayer gameLayer = new GDGameLayer(NullAnimationFactory.getFactoryInstance().getInstance(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, new VelocityProperties(9600, 9600), RemoteInfo.REMOTE_INFO, this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, this.animationBehaviorFactory.create(), this.resetAnimationBehavior);
        return gameLayer;
    }
}

