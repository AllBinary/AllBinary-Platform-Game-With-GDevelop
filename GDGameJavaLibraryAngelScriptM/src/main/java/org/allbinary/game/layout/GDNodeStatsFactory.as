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
// package org.allbinary.game.layout

class GDNodeStatsFactory : BaseGDNodeStats
{
    CallCountGDNodeStats@ callCountGDNodeStats_GDNodeStatsFactory;
    CallStackGDNodeStats@ callStackGDNodeStats_GDNodeStatsFactory;

    // Java field initializers run after the super constructor
    void jfields_GDNodeStatsFactory()
    {
    @this.callCountGDNodeStats_GDNodeStatsFactory = CallCountGDNodeStats().jinit_CallCountGDNodeStats();
    @this.callStackGDNodeStats_GDNodeStatsFactory = CallStackGDNodeStats().jinit_CallStackGDNodeStats();
    }

    GDNodeStatsFactory@ jinit_GDNodeStatsFactory()
    {
        this.jinit_BaseGDNodeStats();
        this.jfields_GDNodeStatsFactory();
        return this;
    }
    

    void reset()
    {
        this.callCountGDNodeStats_GDNodeStatsFactory.reset();
        this.callStackGDNodeStats_GDNodeStatsFactory.reset();
    }
    

    void push(int index, int name)
    {
        this.callCountGDNodeStats_GDNodeStatsFactory.push(index, name);
        this.callStackGDNodeStats_GDNodeStatsFactory.push(index, name);
    }
    

    void log(StringMaker@ stringBuilder, JObject@ anyType)
    {
        this.callCountGDNodeStats_GDNodeStatsFactory.log(stringBuilder);
        this.callStackGDNodeStats_GDNodeStatsFactory.log(stringBuilder, anyType);
    }
}

namespace GDNodeStatsFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = BaseGDNodeStats().jinit_BaseGDNodeStats();
    }

    BaseGDNodeStats@ jcell_instance;
    BaseGDNodeStats@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(BaseGDNodeStats@ value) property { jclinit(); @jcell_instance = value; }
    

    BaseGDNodeStats@ getInstance()
    {
        return GDNodeStatsFactory::instance;
    }
}

