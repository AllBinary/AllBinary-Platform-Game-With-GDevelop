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
using CommonSeps = org.allbinary.@string.CommonSeps;
using GDGameSoftwareInfo = org.allbinary.game.canvas.GDGameSoftwareInfo;

namespace org.allbinary.logic.system.security.licensing;

public class GDGamePCClientInformation : AbeClientInformation
{
    public static readonly GDGamePCClientInformation instance = new GDGamePCClientInformation();
    private const string PC_DESC = "PC";
    public GDGamePCClientInformation() : base(JavaText.of(GDGameSoftwareInfo.getInstance().getName()) + JavaText.of(GDGamePCClientInformation.PC_DESC), GDGameSoftwareInfo.getInstance().getVersion(), JavaText.of(GDGameSoftwareInfo.getInstance().getName()) + JavaText.of(GDGamePCClientInformation.PC_DESC) + JavaText.of(CommonSeps.getInstance().SPACE) + JavaText.of(GDGameSoftwareInfo.getInstance().getVersion()), GDGameSoftwareInfo.getInstance().toShortString())
    {
        // Constructor invocation emitted in the initializer.
    }

}

