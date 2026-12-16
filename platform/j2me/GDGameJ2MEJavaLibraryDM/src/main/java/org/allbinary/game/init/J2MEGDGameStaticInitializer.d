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
module org_allbinary_game_init_J2MEGDGameStaticInitializer;

import jall;
static import org_allbinary_game_resource_ResourceInitialization;
static import org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory;
static import javax_microedition_lcdui_CommandListener;
static import org_allbinary_game_configuration_GDGameGameFeatures;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_game_init_GDGameStaticInitializer;

class J2MEGDGameStaticInitializer : org_allbinary_game_init_GDGameStaticInitializer.GDGameStaticInitializer
{
    alias ResourceInitialization = org_allbinary_game_resource_ResourceInitialization.ResourceInitialization;
    alias ProgressCanvasFactory = org_allbinary_graphics_canvas_transition_progress_ProgressCanvasFactory.ProgressCanvasFactory;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias GDGameGameFeatures = org_allbinary_game_configuration_GDGameGameFeatures.GDGameGameFeatures;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias GDGameStaticInitializer = org_allbinary_game_init_GDGameStaticInitializer.GDGameStaticInitializer;
    private bool platformGameInitialized;
    static if (__traits(hasMember, org_allbinary_game_init_GDGameStaticInitializer.GDGameStaticInitializer, "initKey") && __traits(getOverloads, org_allbinary_game_init_GDGameStaticInitializer.GDGameStaticInitializer, "initKey").length > 0) alias initKey = org_allbinary_game_init_GDGameStaticInitializer.GDGameStaticInitializer.initKey;
    static if (__traits(hasMember, org_allbinary_game_init_GDGameStaticInitializer.GDGameStaticInitializer, "init_") && __traits(getOverloads, org_allbinary_game_init_GDGameStaticInitializer.GDGameStaticInitializer, "init_").length > 0) alias init_ = org_allbinary_game_init_GDGameStaticInitializer.GDGameStaticInitializer.init_;
    

    this(ResourceInitialization[] resourceInitializationArray, int portion)
    {
        super(resourceInitializationArray, portion);
    }
    

    override void initKey(int portion)
    {
        super.initKey(portion);
    }
    

    override void init_(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, int level)
    {
        super.init_(abeClientInformation, commandListener, level);
        if (this.isPlatformGameInitialized()) {
            return;
        }
        this.setPlatformGameInitialized(true);
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Game Options");
        new GDGameGameFeatures().init_();
    }
    

    void setPlatformGameInitialized(bool platformGameInitialized)
    {
        this.platformGameInitialized = platformGameInitialized;
    }
    

    bool isPlatformGameInitialized()
    {
        return this.platformGameInitialized;
    }
}

