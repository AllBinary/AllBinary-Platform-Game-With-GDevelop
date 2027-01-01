/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
module org_allbinary_game_layer_GDAnimationBehaviorBase;

import jall;
static import org_allbinary_animation_AnimationInterfaceFactoryInterface;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_string_CommonStrings;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_logic_communication_log_LogUtil;
static import org_allbinary_game_layer_GDGameLayer;

class GDAnimationBehaviorBase : JObjectBase
{
    alias AnimationInterfaceFactoryInterface = org_allbinary_animation_AnimationInterfaceFactoryInterface.AnimationInterfaceFactoryInterface;
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias CommonStrings = org_allbinary_string_CommonStrings.CommonStrings;
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias LogUtil = org_allbinary_logic_communication_log_LogUtil.LogUtil;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    LogUtil logUtil; alias logUtil_jfield = logUtil;
    private static __gshared GDAnimationBehaviorBase jcell_instance;
    private static ref GDAnimationBehaviorBase instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDAnimationBehaviorBase();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDAnimationBehaviorBase()
{
    this.logUtil = LogUtil.getInstance();
}

this()
{
    this.jfields_GDAnimationBehaviorBase();
}
    static if (__traits(hasMember, JObjectBase, "toString") && __traits(getOverloads, JObjectBase, "toString").length > 0) alias toString = JObjectBase.toString;
    

    static GDAnimationBehaviorBase getInstance()
    {
        return GDAnimationBehaviorBase.instance;
    }
    

    IndexedAnimation[] init_(GDObject gdObject, AnimationInterfaceFactoryInterface[] animationInterfaceFactoryInterfaceArray)
    {
        int size = cast(int) animationInterfaceFactoryInterfaceArray.length;
        IndexedAnimation[] initIndexedAnimationInterfaceArray = jnewArray!(IndexedAnimation[])(size);
        for (int index = 0; index < size; index++) {
            try { try {
                initIndexedAnimationInterfaceArray[index] = jcast!(IndexedAnimation)(animationInterfaceFactoryInterfaceArray[index].getInstance(gdObject.hashCode()));
            } catch (JRangeError jrange) { throw jindexException(jrange); } } catch (JException e) {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(jstr(new StringMaker().append(jstr(animationInterfaceFactoryInterfaceArray[index])).append(" index: ").appendint(index)), this, commonStrings.CONSTRUCTOR, e);
                this.logUtil.put(jstr(gdObject), this, commonStrings.CONSTRUCTOR, e);
            }
        }
        return initIndexedAnimationInterfaceArray;
    }
    

    void setAnimationArray(IndexedAnimation[] rotationAnimationInterfaceArray)
    {
    }
    

    bool hasFocus()
    {
        return false;
    }
    

    void setFocus(bool focused)
    {
    }
    

    void add(GDGameLayer gameLayer)
    {
    }
    

    void set(GDGameLayer gameLayer, GDObject gdObject)
    {
    }
    

    void setRotation(GDGameLayer gameLayer, short angleAdjustment)
    {
    }
    

    void animate(GDObject gdObject, IndexedAnimation[] initIndexedAnimationInterfaceArray, long timeDelta)
    {
    }
    

    void toString(GDObject gdObject, StringMaker stringBuffer)
    {
    }
}

