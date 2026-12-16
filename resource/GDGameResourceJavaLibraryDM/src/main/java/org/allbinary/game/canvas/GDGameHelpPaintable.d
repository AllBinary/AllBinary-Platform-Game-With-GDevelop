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
module org_allbinary_game_canvas_GDGameHelpPaintable;

import jall;
static import org_allbinary_game_paint_help_HelpPaintable;
static import org_allbinary_graphics_color_BasicColorFactory;

class GDGameHelpPaintable : org_allbinary_game_paint_help_HelpPaintable.HelpPaintable
{
    alias HelpPaintable = org_allbinary_game_paint_help_HelpPaintable.HelpPaintable;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    private static __gshared HelpPaintable jcell_SINGLETON;
    private static ref HelpPaintable SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new GDGameHelpPaintable();
}
    

    static HelpPaintable getInstance()
    {
        return GDGameHelpPaintable.SINGLETON;
    }
    

    this()
    {
        super("Help Screen", BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().RED);
        this.setInputInfoP(jtyped(cast(string[])["Line 1", "Line 2"]));
    }
}

