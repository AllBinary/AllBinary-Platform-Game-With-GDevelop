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
module org_allbinary_game_canvas_GDGameStartCanvas;

import jall;
static import org_allbinary_game_canvas_GDGameSoftwareInfo;
static import org_allbinary_game_canvas_GDGameMenuPaintable;
static import javax_microedition_lcdui_CommandListener;
static import javax_microedition_lcdui_NullCommandListener;
static import org_allbinary_game_init_GDGameStaticInitializerFactory;
static import org_allbinary_game_layer_GDGameLayerManager;
static import org_allbinary_logic_communication_log_PreLogUtil;
static import org_allbinary_game_GameInfo;
static import org_allbinary_game_GameMode;
static import org_allbinary_game_GameTypeFactory;
static import org_allbinary_game_PlayerTypesFactory;
static import org_allbinary_game_configuration_GameSpeed;
static import org_allbinary_game_displayable_canvas_DemoCanvas;
static import org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface;
static import org_allbinary_game_layer_AllBinaryGameLayerManager;
static import org_allbinary_game_paint_ColorFillPaintableFactory;
static import org_allbinary_game_score_BasicHighScoresFactory;
static import org_allbinary_graphics_color_BasicColorFactory;
static import org_allbinary_graphics_form_FormPaintable;
static import org_allbinary_graphics_paint_NullInitUpdatePaintable;
static import org_allbinary_graphics_paint_NullPaintable;
static import org_allbinary_logic_system_security_licensing_AbeClientInformationInterface;
static import org_allbinary_game_canvas_GD0SpecialAnimation;
static import org_allbinary_game_canvas_GDGameGameCanvas;

class GDGameStartCanvas : org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas
{
    alias GDGameSoftwareInfo = org_allbinary_game_canvas_GDGameSoftwareInfo.GDGameSoftwareInfo;
    alias GDGameMenuPaintable = org_allbinary_game_canvas_GDGameMenuPaintable.GDGameMenuPaintable;
    alias CommandListener = javax_microedition_lcdui_CommandListener.CommandListener;
    alias NullCommandListener = javax_microedition_lcdui_NullCommandListener.NullCommandListener;
    alias GDGameStaticInitializerFactory = org_allbinary_game_init_GDGameStaticInitializerFactory.GDGameStaticInitializerFactory;
    alias GDGameLayerManager = org_allbinary_game_layer_GDGameLayerManager.GDGameLayerManager;
    alias PreLogUtil = org_allbinary_logic_communication_log_PreLogUtil.PreLogUtil;
    alias GameInfo = org_allbinary_game_GameInfo.GameInfo;
    alias GameMode = org_allbinary_game_GameMode.GameMode;
    alias GameTypeFactory = org_allbinary_game_GameTypeFactory.GameTypeFactory;
    alias PlayerTypesFactory = org_allbinary_game_PlayerTypesFactory.PlayerTypesFactory;
    alias GameSpeed = org_allbinary_game_configuration_GameSpeed.GameSpeed;
    alias DemoCanvas = org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas;
    alias GameCanvasRunnableInterface = org_allbinary_game_displayable_canvas_GameCanvasRunnableInterface.GameCanvasRunnableInterface;
    alias AllBinaryGameLayerManager = org_allbinary_game_layer_AllBinaryGameLayerManager.AllBinaryGameLayerManager;
    alias ColorFillPaintableFactory = org_allbinary_game_paint_ColorFillPaintableFactory.ColorFillPaintableFactory;
    alias BasicHighScoresFactory = org_allbinary_game_score_BasicHighScoresFactory.BasicHighScoresFactory;
    alias BasicColorFactory = org_allbinary_graphics_color_BasicColorFactory.BasicColorFactory;
    alias FormPaintable = org_allbinary_graphics_form_FormPaintable.FormPaintable;
    alias NullInitUpdatePaintable = org_allbinary_graphics_paint_NullInitUpdatePaintable.NullInitUpdatePaintable;
    alias NullPaintable = org_allbinary_graphics_paint_NullPaintable.NullPaintable;
    alias AbeClientInformationInterface = org_allbinary_logic_system_security_licensing_AbeClientInformationInterface.AbeClientInformationInterface;
    alias GD0SpecialAnimation = org_allbinary_game_canvas_GD0SpecialAnimation.GD0SpecialAnimation;
    alias GDGameGameCanvas = org_allbinary_game_canvas_GDGameGameCanvas.GDGameGameCanvas;
    private int WAIT; alias WAIT_jfield = WAIT;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDGameStartCanvas()
{
    this.WAIT = ((GameSpeed.getInstance().getDelay() * 3) >> 1);
}
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas, "initPostPaint") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas, "initPostPaint").length > 0) alias initPostPaint = org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas.initPostPaint;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas, "getNextRandom") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas, "getNextRandom").length > 0) alias getNextRandom = org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas.getNextRandom;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas, "createGameLayerManager") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas, "createGameLayerManager").length > 0) alias createGameLayerManager = org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas.createGameLayerManager;
    static if (__traits(hasMember, org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas, "createRunnable") && __traits(getOverloads, org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas, "createRunnable").length > 0) alias createRunnable = org_allbinary_game_displayable_canvas_DemoCanvas.DemoCanvas.createRunnable;
    

    this(AbeClientInformationInterface abeClientInformation, CommandListener commandListener)
    {
        super(abeClientInformation, commandListener, new BasicHighScoresFactory(abeClientInformation, GDGameSoftwareInfo.getInstance()), NullPaintable.getInstance(), NullInitUpdatePaintable.getInstance(), new GDGameStaticInitializerFactory(), false);
        this.jfields_GDGameStartCanvas();
        this.setWait(this.WAIT);
        GD0SpecialAnimation.getInstance(this, AllBinaryGameLayerManager.getNullInstance());
    }
    

    override void initPostPaint()
    {
        this.setBasicGameDemoPaintable(new GDGameMenuPaintable(new FormPaintable(this.getMenuForm())));
        this.setSpecialAnimationInterface(GD0SpecialAnimation.getInstance());
        this.setDefaultPaintableInterface(ColorFillPaintableFactory.getInstance_jstatic().getInstance(BasicColorFactory.getInstance().RED, false));
    }
    

    override int getNextRandom()
    {
        PreLogUtil.put("******************Demo Next Random Is Always 1", this, "getNextRandom");
        return 1;
    }
    

    override AllBinaryGameLayerManager createGameLayerManager(int randomValue)
    {
        GameInfo gameInfo = new GameInfo(GameTypeFactory.getInstance().BOT, GameMode.SERVER, PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE, GDGameLayerManager.MAX_LEVEL, randomValue);
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        return new GDGameLayerManager(basicColorFactory.NULL_COLOR, basicColorFactory.NULL_COLOR, gameInfo);
    }
    

    override GameCanvasRunnableInterface createRunnable(int randomValue)
    {
        return new GDGameGameCanvas(this.abeClientInformation, NullCommandListener.NULL_COMMAND_LISTENER, this.createGameLayerManager(this.getNextRandom()));
    }
}

