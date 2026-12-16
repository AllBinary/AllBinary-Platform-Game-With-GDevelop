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
module org_allbinary_game_canvas_GDGameInputMappingHelpPaintable;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_gd_input_GDGameGameInputMappingFactory;
static import org_allbinary_animation_AnimationInterface;
static import org_allbinary_game_paint_help_HelpPaintable;
static import org_allbinary_game_paint_help_InputMappingHelpPaintable;
static import org_allbinary_graphics_color_BasicColorFactory;

class GDGameInputMappingHelpPaintable : org_allbinary_game_paint_help_InputMappingHelpPaintable.InputMappingHelpPaintable, org_allbinary_animation_AnimationInterface.AnimationInterface
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameGameInputMappingFactory = org_allbinary_game_gd_input_GDGameGameInputMappingFactory.GDGameGameInputMappingFactory;
    alias AnimationInterface = org_allbinary_animation_AnimationInterface.AnimationInterface;
    alias HelpPaintable = org_allbinary_game_paint_help_HelpPaintable.HelpPaintable;
    alias InputMappingHelpPaintable = org_allbinary_game_paint_help_InputMappingHelpPaintable.InputMappingHelpPaintable;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    private static __gshared HelpPaintable jcell_SINGLETON;
    private static ref HelpPaintable SINGLETON() { jclinit(); return jcell_SINGLETON; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_SINGLETON = new GDGameInputMappingHelpPaintable();
}
    

    static HelpPaintable getInstance()
    {
        return GDGameInputMappingHelpPaintable.SINGLETON;
    }
    

    this()
    {
        super(GDGameGameInputMappingFactory.getInstance().get(), BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().YELLOW);
    }
    

    void paintXY(Graphics graphics, int x, int y)
    {
    }
    

    void paintThreedXYZ(Graphics graphics, int x, int y, int z)
    {
    }
    

    void nextFrame()
    {
    }
}

