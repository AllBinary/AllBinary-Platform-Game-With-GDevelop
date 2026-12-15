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

using System;
using System.Linq;
using ResourceInitialization = org.allbinary.game.resource.ResourceInitialization;
using ProgressCanvasFactory = org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
using CommandListener = javax.microedition.lcdui.CommandListener;
using GDGameGameFeatures = org.allbinary.game.configuration.GDGameGameFeatures;
using AbeClientInformationInterface = org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;

namespace org.allbinary.game.init;

public class J2MEGDGameStaticInitializer : GDGameStaticInitializer
{
    private bool platformGameInitialized = false;
    public J2MEGDGameStaticInitializer(ResourceInitialization[] resourceInitializationArray, int portion) : base(resourceInitializationArray, portion)
    {
        // Constructor invocation emitted in the initializer.
    }

    // throws Exception
    public override void initKey(int portion)
    {
        base.initKey(portion);
    }

    // throws Exception
    public override void init(AbeClientInformationInterface abeClientInformation, CommandListener commandListener, int level)
    {
        base.init(abeClientInformation, commandListener, level);
        if (this.isPlatformGameInitialized()) {
            return;
        }
        this.setPlatformGameInitialized(true);
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Game Options");
        new GDGameGameFeatures().init();
    }

    public virtual void setPlatformGameInitialized(bool platformGameInitialized)
    {
        this.platformGameInitialized = platformGameInitialized;
    }

    public virtual bool isPlatformGameInitialized()
    {
        return this.platformGameInitialized;
    }

}

