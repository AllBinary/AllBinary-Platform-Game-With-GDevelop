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
// package org.allbinary.game.layer

class GDAnimationBehaviorBase : JObjectBase
{
    LogUtil@ logUtil;

    // Java field initializers run after the super constructor
    void jfields_GDAnimationBehaviorBase()
    {
    @this.logUtil = LogUtil::getInstance();
    }

    GDAnimationBehaviorBase@ jinit_GDAnimationBehaviorBase()
    {
        this.jfields_GDAnimationBehaviorBase();
        return this;
    }
    

    IndexedAnimation@[]@ init(GDObject@ gdObject, AnimationInterfaceFactoryInterface@[]@ animationInterfaceFactoryInterfaceArray)
    {
        int size = int(animationInterfaceFactoryInterfaceArray.length());
        IndexedAnimation@[]@ initIndexedAnimationInterfaceArray = array<IndexedAnimation@>(size);
        for (int index = 0; index < size; index++) {
            try {
                auto jo1 = animationInterfaceFactoryInterfaceArray[index]; @initIndexedAnimationInterfaceArray[index] = cast<IndexedAnimation>(jo1.getInstance(gdObject.hashCode()));
            } catch {
                Throwable@ jex0 = jcatch();
                if (cast<Exception>(jex0) !is null) {
                    Exception@ e = cast<Exception>(jex0);
                CommonStrings@ commonStrings = CommonStrings::getInstance();
                auto jo2 = StringMaker().jinit_StringMaker(); this.logUtil.put(jo2.append(animationInterfaceFactoryInterfaceArray[index].toString()).append(" index: ").appendint(index).toString(), this, commonStrings.CONSTRUCTOR, e);
                this.logUtil.put(gdObject.toString(), this, commonStrings.CONSTRUCTOR, e);
                }
                else { jthrow(jex0); }
            }
        }
        return initIndexedAnimationInterfaceArray;
    }
    

    void setAnimationArray(IndexedAnimation@[]@ rotationAnimationInterfaceArray)
    {
    }
    

    bool hasFocus()
    {
        return false;
    }
    

    void setFocus(bool focused)
    {
    }
    

    void add(GDGameLayer@ gameLayer)
    {
    }
    

    void set(GDGameLayer@ gameLayer, GDObject@ gdObject)
    {
    }
    

    void setRotation(GDGameLayer@ gameLayer, int16 angleAdjustment)
    {
    }
    

    void animate(GDObject@ gdObject, IndexedAnimation@[]@ initIndexedAnimationInterfaceArray, int64 timeDelta)
    {
    }
    

    void toString(GDObject@ gdObject, StringMaker@ stringBuffer)
    {
    }
}

namespace GDAnimationBehaviorBase
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDAnimationBehaviorBase().jinit_GDAnimationBehaviorBase();
    }

    GDAnimationBehaviorBase@ jcell_instance;
    GDAnimationBehaviorBase@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDAnimationBehaviorBase@ value) property { jclinit(); @jcell_instance = value; }
    

    GDAnimationBehaviorBase@ getInstance()
    {
        return GDAnimationBehaviorBase::instance;
    }
}

