<?xml version="1.0" encoding="UTF-8" ?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    
    <xsl:import href="../GDGameGeneratedJavaLibraryM/src/main/java/case.xsl" />
    
    <xsl:output method="html" indent="yes" />

    <xsl:template match="/game">

/*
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
package org.allbinary.game;

import javax.microedition.lcdui.Command;
import javax.microedition.lcdui.Displayable;

//import org.allbinary.game.canvas.GDGameStartCanvas;
<xsl:variable name="totalLayouts" ><xsl:for-each select="layouts" ><xsl:if test="position() = last()" ><xsl:value-of select="position()" /></xsl:if></xsl:for-each></xsl:variable>
//totalLayouts=<xsl:value-of select="$totalLayouts" />
<xsl:for-each select="layouts" >
    <xsl:variable name="name2" ><xsl:value-of select="translate(name, '_', ' ')" /></xsl:variable>
    <!--
    <xsl:variable name="name3" ><xsl:if test="position() != 2 and $totalLayouts != 1" >GDGameStart</xsl:if><xsl:if test="position() = 2 or $totalLayouts = 1" >GDGame</xsl:if><xsl:call-template name="camelcase" ><xsl:with-param name="text" ><xsl:value-of select="$name2" /></xsl:with-param></xsl:call-template>Canvas</xsl:variable>
    -->
    <xsl:variable name="name3" >GDGame<xsl:call-template name="camelcase" ><xsl:with-param name="text" ><xsl:value-of select="$name2" /></xsl:with-param></xsl:call-template>Canvas</xsl:variable>
    <xsl:variable name="name" ><xsl:value-of select="translate($name3, ' ', '')" /></xsl:variable>
    import org.allbinary.game.canvas.<xsl:value-of select="$name" />;
    import org.allbinary.game.midlet.<xsl:value-of select="$name" />Runnable;
</xsl:for-each>                
import org.allbinary.canvas.RunnableCanvas;
import org.allbinary.game.canvas.GDGameInputMappingHelpPaintable;
import org.allbinary.game.canvas.GDGameSoftwareInfo;
import org.allbinary.game.canvas.GDDeviceVibration;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.layer.GDGameLayerManager;
import org.allbinary.media.audio.GDGameSoundsFactory;

import org.allbinary.string.CommonStrings;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.GameInfo;
import org.allbinary.game.GameMode;
import org.allbinary.game.GameTypeFactory;
import org.allbinary.game.midlet.LicenseCheckRunnableFactory;
import org.allbinary.game.midlet.LicensedDemoSetupFactory;
import org.allbinary.game.PlayerTypesFactory;
import org.allbinary.game.score.HighScoresCanvasNoInputProcessorFactory;
import org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface;
import org.allbinary.game.identification.GroupFactory;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
//import org.allbinary.game.midlet.DemoGameMidletEvent;
//import org.allbinary.game.midlet.DemoGameMidletEventHandler;
//import org.allbinary.game.midlet.DemoGameMidletStateFactory;
import org.allbinary.game.midlet.LicenseLevelUtil;
import org.allbinary.game.midlet.LicenseLoadingTypeFactory;
import org.allbinary.game.midlet.SpecialDemoGameMidlet;
import org.allbinary.game.paint.help.HelpPaintable;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.NoHighScoresFactory;
import org.allbinary.game.score.HighScoresPaintable;
import org.allbinary.game.score.displayable.HighScoresCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
<xsl:if test="properties/gdSourceResolution='true'">import org.allbinary.AndroidUtil;
import org.allbinary.graphics.displayable.DisplayInfoSingleton;</xsl:if>
import org.allbinary.image.opengles.OpenGLESImageExclusionUtil;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.licensing.ClientInformationFactory;
import org.allbinary.media.audio.AllBinaryMediaManagerShutdown;
import org.allbinary.media.audio.EarlySoundsFactory;
import org.allbinary.midlet.MidletStrings;
import org.allbinary.thread.PrimaryThreadPool;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.util.ABHashtable;

/**
 * @author user
 */
public class GDGameMIDlet extends
   SpecialDemoGameMidlet
   //DemoGameMidlet
{

   private final GameTickTimeDelayHelper gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
   private final GameGlobalsFactory gameGlobalsFactory = GameGlobalsFactory.getInstance();

   public GDGameMIDlet(final ClientInformationFactory clientInformationFactory)
   {
       super(clientInformationFactory, LicenseLoadingTypeFactory.getIntance().OTHER, new LicensedDemoSetupFactory(), new LicenseCheckRunnableFactory());
       <xsl:if test="//actions[starts-with(type/value,'DeviceVibration::')]">
       GDDeviceVibration.installDisplay(new GDDeviceVibration.Output() {
           @Override
           public void vibrate(final int milliseconds) {
               GDGameMIDlet.this.getDisplay().vibrate(milliseconds);
           }
       });
       </xsl:if>
       <xsl:if test="properties/gdSourceResolution='true' and number(properties/windowWidth) &gt; 0 and number(properties/windowHeight) &gt; 0">
       <xsl:variable name="startupResolution" select="layouts[1]/events[not(disabled='true') and count(conditions)=1 and conditions[(type/value='SceneJustBegins' or type/value='DepartScene') and not(type/inverted='true')]]/actions[type/value='SetGameResolutionSize' and not(disabled='true')]"/>
       <xsl:variable name="initialWidth" select="floor(properties/windowWidth)"/>
       <xsl:variable name="initialHeight" select="floor(properties/windowHeight)"/>
       // The Android activity fits both dimensions to the hardware viewport before MIDlet startup.
       if (!AndroidUtil.isAndroid()) {
           DisplayInfoSingleton.getInstance().setScaleLargestTo(Math.max(<xsl:value-of select="$initialWidth"/>, <xsl:value-of select="$initialHeight"/>));
       }
       <!-- The framebuffer cap is established before startup events run. A
            constant resolution request may be larger than the editor canvas. -->
       <xsl:for-each select="$startupResolution[last()]">
           <xsl:variable name="width" select="normalize-space(parameters[2])"/>
           <xsl:variable name="height" select="normalize-space(parameters[3])"/>
           <xsl:variable name="w"><xsl:choose>
               <xsl:when test="contains($width,'*')"><xsl:value-of select="number(substring-before($width,'*')) * number(substring-after($width,'*'))"/></xsl:when>
               <xsl:otherwise><xsl:value-of select="number($width)"/></xsl:otherwise>
           </xsl:choose></xsl:variable>
           <xsl:variable name="h"><xsl:choose>
               <xsl:when test="contains($height,'*')"><xsl:value-of select="number(substring-before($height,'*')) * number(substring-after($height,'*'))"/></xsl:when>
               <xsl:otherwise><xsl:value-of select="number($height)"/></xsl:otherwise>
           </xsl:choose></xsl:variable>
           <xsl:if test="number($w) &gt; 0 and number($h) &gt; 0 and (number($w) &gt; $initialWidth or number($h) &gt; $initialHeight)">
       DisplayInfoSingleton.getInstance().setScaleLargestTo(Math.max(Math.max(<xsl:value-of select="$initialWidth"/>, <xsl:value-of select="$initialHeight"/>), Math.max(<xsl:value-of select="floor($w)"/>, <xsl:value-of select="floor($h)"/>)));
           </xsl:if>
       </xsl:for-each>
       </xsl:if>
       //this.setSaveGameForm(SaveGameForm.getInstance(this, "Save Game"));
       
       //com.sun.lwuit.Display.init(this);
       
       //objectsGroups count=<xsl:value-of select="count(//objectsGroups)" /> + //object count=<xsl:value-of select="count(//objects)" /> + 1
       final int SIZE = <xsl:value-of select="count(//objectsGroups) + count(//objects) + 1" />;
       final String[] groupNames = new String[SIZE];
       final String GROUP_ = "Group ";
       final StringMaker stringBuilder = new StringMaker();
       for(int index = 0; index <xsl:text disable-output-escaping="yes" >&lt;</xsl:text> SIZE; index++) {
           stringBuilder.delete(0, stringBuilder.length());
           groupNames[index] = stringBuilder.append(GROUP_).appendint(index).toString();
       }
       GroupFactory.getInstance().init((short) SIZE, groupNames);
       GroupLayerManagerListener.getInstance().init(SIZE);

       final OpenGLESImageExclusionUtil openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance();
       <xsl:for-each select="/game/properties/custom" >
           <xsl:if test="custom_scale" >
       openGLESImageExclusionUtil.list.add("<xsl:value-of select="name" />");
           </xsl:if>
       </xsl:for-each>
   }

   @Override
   protected HelpPaintable getHelpPaintable()
   throws Exception
   {
       //return GDGameHelpPaintable.getInstance();
       return GDGameInputMappingHelpPaintable.getInstance();
   }

<xsl:for-each select="layouts" >
    <xsl:variable name="name2" ><xsl:value-of select="translate(name, '_', ' ')" /></xsl:variable>
    <!--
    <xsl:variable name="name3" ><xsl:if test="position() != 2 and $totalLayouts != 1" >GDGameStart</xsl:if><xsl:if test="position() = 2 or $totalLayouts = 1" >GDGame</xsl:if><xsl:call-template name="camelcase" ><xsl:with-param name="text" ><xsl:value-of select="$name2" /></xsl:with-param></xsl:call-template>Canvas</xsl:variable>
    -->
    <xsl:variable name="name3" >GDGame<xsl:call-template name="camelcase" ><xsl:with-param name="text" ><xsl:value-of select="$name2" /></xsl:with-param></xsl:call-template>Canvas</xsl:variable>
    <xsl:variable name="name" ><xsl:value-of select="translate($name3, ' ', '')" /></xsl:variable>
    <!--
    <xsl:if test="position() = 1 and $totalLayouts > 1" >
   public GameCanvasRunnableInterface createDemoGameCanvasRunnableInterface() throws Exception
   {
       return new <xsl:value-of select="$name" />(this.abeClientInformation, this);
      //return new GDGameStartCanvas(this.abeClientInformation, this);
   }
    </xsl:if>
    -->
    <!--
    <xsl:if test="position() = 2 or $totalLayouts = 1" >
   public GameCanvasRunnableInterface createGameCanvasRunnable(final AllBinaryGameLayerManager allBinaryGameLayerManager) throws Exception
   {
       return new <xsl:value-of select="$name" />(this.abeClientInformation, this, allBinaryGameLayerManager);
       //return new GDGameGameCanvas(this.abeClientInformation, this, allBinaryGameLayerManager);
   }    
    </xsl:if>
    <xsl:if test="position() != 1 and position() != 2" >
   public GameCanvasRunnableInterface create<xsl:value-of select="$name" />RunnableInterface() throws Exception
   {
       return new <xsl:value-of select="$name" />(this.abeClientInformation, this);
      //return new GDGameStartCanvas(this.abeClientInformation, this);
   }

    public synchronized void set<xsl:value-of select="$name" />RunnableInterface() throws Exception
    {
        this.logUtil.putF(this.commonStrings.START, this, "set<xsl:value-of select="$name" />");

        ////TWB - Loading Feature Change - Can remove remark after testing
        ProgressCanvasFactory.getInstance().start();

        PrimaryThreadPool.getInstance().runTask(new <xsl:value-of select="$name" />Runnable(this));
        //this.postDemoSetup();
    }
    </xsl:if>
    -->

    <xsl:if test="position() = 1" >
   @Override
   public GameCanvasRunnableInterface createDemoGameCanvasRunnableInterface() throws Exception
   {
       return this.create<xsl:value-of select="$name" />RunnableInterface();
   }
    </xsl:if>

    <xsl:if test="position() = 2 or $totalLayouts = 1" >
   @Override
   public GameCanvasRunnableInterface createGameCanvasRunnable(final AllBinaryGameLayerManager allBinaryGameLayerManager) throws Exception
   {
       return this.create<xsl:value-of select="$name" />RunnableInterface(allBinaryGameLayerManager);
   }    
    </xsl:if>

   public GameCanvasRunnableInterface create<xsl:value-of select="$name" />RunnableInterface() throws Exception
   {
       return new <xsl:value-of select="$name" />(this.abeClientInformation, this, this.createGameLayerManager());
       //return new GDGameGameCanvas(this.abeClientInformation, this, this.createGameLayerManager());
   }    

   public GameCanvasRunnableInterface create<xsl:value-of select="$name" />RunnableInterface(final AllBinaryGameLayerManager allBinaryGameLayerManager) throws Exception
   {
       return new <xsl:value-of select="$name" />(this.abeClientInformation, this, allBinaryGameLayerManager);
       //return new GDGameGameCanvas(this.abeClientInformation, this, allBinaryGameLayerManager);
   }    

    public synchronized void set<xsl:value-of select="$name" />RunnableInterface() throws Exception
    {
        this.logUtil.putF(this.commonStrings.START, this, "set<xsl:value-of select="$name" />");

        ////TWB - Loading Feature Change - Can remove remark after testing
        ProgressCanvasFactory.getInstance().start();

        final ABHashtable<xsl:text disable-output-escaping="yes" >&lt;</xsl:text>Object, Object<xsl:text disable-output-escaping="yes" >&gt;</xsl:text> hashtable = this.getStartStateHashtable();
        this.setStartStateHashtable(StdUtil.getInstance().NULL_TABLE);
        
        PrimaryThreadPool.getInstance().runTask(new <xsl:value-of select="$name" />Runnable(this, hashtable));
        //this.postDemoSetup();
    }
    
</xsl:for-each>                

   @Override
   protected HighScoresCanvas createHighScoresCanvas() throws Exception
   {
       final AllBinaryGameLayerManager layerManager = this.createGameLayerManager();
       return new HighScoresCanvas(this,
           layerManager,
           layerManager.getGameInfo(),
               new HighScoresPaintable(),
               //new BasicHighScoresFactory(GDGameSoftwareInfo.getInstance())
               NoHighScoresFactory.getInstance(), 
               new HighScoresCanvasNoInputProcessorFactory()
              );
   }

   @Override
   public int getHighestLevel()
   {
	   PreLogUtil.put("******************Demo Level Limited To: 6", this, "getMaxLevel");
       return LicenseLevelUtil.getInstance().getMaxLevel(GDGameLayerManager.MAX_LEVEL, 6);
   }

   @Override
   protected AllBinaryGameLayerManager createGameLayerManager()
   {
       final GameInfo gameInfo = new GameInfo(
               GameTypeFactory.getInstance().SINGLE_PLAYER, GameMode.SERVER,
               PlayerTypesFactory.getInstance().PLAYER_TYPE_ONE,
               this.getHighestLevel(), <xsl:if test="//variables[name/text() = 'level']" >org.allbinary.game.canvas.GDGameGlobals.getInstance().level</xsl:if><xsl:if test="not(//variables[name/text() = 'level'])" >1</xsl:if>);

       final BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
       final BasicColor backgroundBasicColor = basicColorFactory.BLACK;
       final BasicColor foregroundBasicColor = basicColorFactory.WHITE;
       return new GDGameLayerManager(backgroundBasicColor, foregroundBasicColor, gameInfo);
   }

   /*
   protected void mediaInit() throws Exception
   {
   }
   */

   @Override
   protected void mediaShutdown() throws Exception
   {
        //Prethis.logUtil.putF(this.commonStrings.START, this, "mediaShutdown - postStopGameCanvasRunnableInterface");

        this.logUtil.putF(this.commonStrings.START, this,
                "mediaShutdown - postStopGameCanvasRunnableInterface");

        AllBinaryMediaManagerShutdown.shutdown(EarlySoundsFactory.getInstance());
        AllBinaryMediaManagerShutdown.shutdown(GDGameSoundsFactory.getInstance());

        this.logUtil.putF(this.commonStrings.END, this,
                "mediaShutdown - postStopGameCanvasRunnableInterface");
   }

//    public synchronized void setDemo() throws Exception
//    {
        <!--
        <xsl:if test="$totalLayouts > 1" >
        this.logUtil.putF(this.commonStrings.START, this, "setDemo");

        ProgressCanvasFactory.getInstance().start();

        PrimaryThreadPool.getInstance().runTask(new StartRunnable(this));
        //this.postDemoSetup();
        </xsl:if>
        <xsl:if test="$totalLayouts = 1" >
        -->
//        final DemoGameMidletEvent startDemoGameMidletEvent = 
//            new DemoGameMidletEvent(this, DemoGameMidletStateFactory.getInstance().START_DEMO);
//        DemoGameMidletEventHandler.getInstance().fireEvent(startDemoGameMidletEvent);

//        this.createGame();
        <!--
        </xsl:if>
        -->
//    }

    @Override
    protected void setDisplay(final Displayable newDisplay)
    {
        this.gameGlobalsFactory.newDisplaybleTime = System.currentTimeMillis();
        //this.logUtil.putF("newDisplaybleTime: " + gameGlobalsFactory.newDisplaybleTime, this, "setDisplay");
        super.setDisplay(newDisplay);
    }

    //private final String NEW_CANVAS = this.commonStrings.START + "newCanvas";
    @Override
    public void startGameCanvasRunnableInterface() throws Exception {
    
        //this.logUtil.putF(NEW_CANVAS, this, "startGameCanvasRunnableInterface");

        this.gameGlobalsFactory.newCanvas = true;
        super.startGameCanvasRunnableInterface();
    }

    @Override
    public synchronized void commandAction(final Command command, final Displayable displayable2) {

        try {

            //PreLogUtil.put(command.getLabel(), this, "commandAction");

            final GDGameCommandFactory gdGameCommandFactory = GDGameCommandFactory.getInstance();

            final Displayable displayable = this.getCurrentDisplayable();
            if(displayable instanceof RunnableCanvas) {
                final RunnableCanvas runnableCanvas = (RunnableCanvas) displayable;
                runnableCanvas.end2();
            }

       <xsl:for-each select="layouts" >
           <xsl:variable name="name2" ><xsl:value-of select="translate(name, '_', ' ')" /></xsl:variable>
           <!--
           <xsl:variable name="name3" ><xsl:if test="position() != 2 and $totalLayouts != 1" >GDGameStart</xsl:if><xsl:if test="position() = 2 or $totalLayouts = 1" >GDGame</xsl:if><xsl:call-template name="camelcase" ><xsl:with-param name="text" ><xsl:value-of select="$name2" /></xsl:with-param></xsl:call-template>Canvas</xsl:variable>
           -->
           <xsl:variable name="name3" >GDGame<xsl:call-template name="camelcase" ><xsl:with-param name="text" ><xsl:value-of select="$name2" /></xsl:with-param></xsl:call-template>Canvas</xsl:variable>
           <xsl:variable name="name" ><xsl:value-of select="translate($name3, ' ', '')" /></xsl:variable>
           <xsl:if test="position() != 1" >} else </xsl:if>if(command.equals(gdGameCommandFactory.<xsl:call-template name="upper-case" ><xsl:with-param name="text" ><xsl:value-of select="translate(name, ' ', '_')" /></xsl:with-param></xsl:call-template>_GD_LAYOUT)) {
           
                if (this.gameStartTimeHelper.isTimeTNT())
                {
                    <!--
                    <xsl:if test="position() = 1 and $totalLayouts > 1" >this.setDemo();</xsl:if>
                    <xsl:if test="position() = 2 or $totalLayouts = 1" >this.createGame();</xsl:if>
                    <xsl:if test="position() != 1 and position() != 2" >this.set<xsl:value-of select="$name" />RunnableInterface();</xsl:if>
                    -->
                    this.set<xsl:value-of select="$name" />RunnableInterface();

                }
                else
                {
                    this.logUtil.putF("Starting Game Too Often", this, MidletStrings.getInstance().COMMAND_ACTION);
                }
           
       </xsl:for-each>                
            } else {
                super.commandAction(command, displayable2);
            }

        }
        catch (Exception e)
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, MidletStrings.getInstance().COMMAND_ACTION, e);
            if (command != GameCommandsFactory.getInstance().EXIT_COMMAND)
            {
                this.exitProgress(false);
            }
        }
    }
}
    </xsl:template>

</xsl:stylesheet>
