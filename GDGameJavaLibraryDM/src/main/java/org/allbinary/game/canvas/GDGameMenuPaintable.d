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
module org_allbinary_game_canvas_GDGameMenuPaintable;

import jall;
static import org_allbinary_game_paint_GameScrollMenuPaintable;
static import org_allbinary_game_paint_MainGameDemoStatePaintable;
static import org_allbinary_game_paint_OwnershipPaintable;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_paint_Paintable;
static import org_allbinary_game_canvas_GDGameHelpPaintable;

class GDGameMenuPaintable : org_allbinary_game_paint_GameScrollMenuPaintable.GameScrollMenuPaintable
{
    alias GameScrollMenuPaintable = org_allbinary_game_paint_GameScrollMenuPaintable.GameScrollMenuPaintable;
    alias MainGameDemoStatePaintable = org_allbinary_game_paint_MainGameDemoStatePaintable.MainGameDemoStatePaintable;
    alias OwnershipPaintable = org_allbinary_game_paint_OwnershipPaintable.OwnershipPaintable;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias Paintable = org_allbinary_graphics_paint_Paintable.Paintable;
    alias GDGameHelpPaintable = org_allbinary_game_canvas_GDGameHelpPaintable.GDGameHelpPaintable;
    

    this(Paintable paintable)
    {
        super(new MainGameDemoStatePaintable(OwnershipPaintable.getInstance(), paintable), OwnershipPaintable.getInstance(), GDGameHelpPaintable.getInstance(), BasicColorFactory.getInstance().YELLOW);
    }
}

