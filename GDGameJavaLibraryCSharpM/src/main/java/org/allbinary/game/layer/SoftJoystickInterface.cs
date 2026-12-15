/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
using GPoint = org.allbinary.graphics.GPoint;

namespace org.allbinary.game.layer;

public interface SoftJoystickInterface
{
    void setId(int id);

    int getId();

    void setPoint(GPoint point);

    GPoint getPoint();

    void setStickForceX(float stickForceX);

    void setStickForceY(float stickForceY);

    float StickForceX();

    float StickForceY();

}

