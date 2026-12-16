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
module org_allbinary_game_layer_SoftJoystickInterface;

import jall;
static import org_allbinary_graphics_GPoint;

interface SoftJoystickInterface : JObject
{
    alias GPoint = org_allbinary_graphics_GPoint.GPoint;
    void setId(int id);
    int getId();
    void setPoint(GPoint point);
    GPoint getPoint();
    void setStickForceX(float stickForceX);
    void setStickForceY(float stickForceY);
    float StickForceX();
    float StickForceY();
}

