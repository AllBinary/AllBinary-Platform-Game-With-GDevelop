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
// package org.allbinary.game.init

class J2MEGDGameStaticInitializer : GDGameStaticInitializer
{
    bool platformGameInitialized_J2MEGDGameStaticInitializer;
    

    J2MEGDGameStaticInitializer@ jinit_J2MEGDGameStaticInitializer(ResourceInitialization@[]@ resourceInitializationArray, int portion)
    {
        this.jinit_GDGameStaticInitializer(resourceInitializationArray, portion);
        return this;
    }
    

    void initKey(int portion)
    {
        GDGameStaticInitializer::initKey(portion);
    }
    

    void init(AbeClientInformationInterface@ abeClientInformation, CommandListener@ commandListener, int level)
    {
        GDGameStaticInitializer::init(abeClientInformation, commandListener, level);
        if (this.isPlatformGameInitialized()) {
            return;
        }
        this.setPlatformGameInitialized(true);
        ProgressCanvasFactory::getInstance().addNormalPortion(50, "Game Options");
        GDGameGameFeatures().jinit_GDGameGameFeatures().init();
    }
    

    void setPlatformGameInitialized(bool platformGameInitialized)
    {
        this.platformGameInitialized_J2MEGDGameStaticInitializer = platformGameInitialized;
    }
    

    bool isPlatformGameInitialized()
    {
        return this.platformGameInitialized_J2MEGDGameStaticInitializer;
    }
}

