/*
 * GDevelop to AllBinary Core
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights
 * reserved. This project is released under the MIT License.
 */

package org.allbinary.gdevelop.loader;

import java.io.File;
import javax.microedition.media.Player;


import org.allbinary.data.resource.ResourceUtil;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.audio.AllBinaryMediaManager;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

/**
 *
 * @author User
 */
public class GDToAllBinarySoundsGenerator
{
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final GDPaths gdPaths = GDPaths.getInstance();
    private final GDToolStrings gdToolStrings = GDToolStrings.getInstance();
    private final GDResources gdResources = GDResources.getInstance();
    
    public final BasicArrayList playSoundResourceClassNameList = new BasicArrayListD();
    
    private final String GD_NAME = "<GDNAME>";
    private final String GD_FILE_NAME = "<GD_FILE_NAME>";
    private final String GD_DURATION = "<GD_DURATION>";
    //xsl template parameters for GD_NAME, GD_FILE_NAME and GD_DURATION
    private final String[] PARAMETER_NAME_ARRAY = {"GDNAME", "GD_FILE_NAME", "GD_DURATION"};
    
    private final String SOUND_ORIGINAL = this.gdPaths.getTemplatePath(this.gdPaths.ROOT_PATH + "resource\\GDGameResourceJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\gd\\resource\\GDSound.xsl");
    private final String SOUND_PATH = this.gdPaths.GEN_PATH + "resource\\GDGameResourceJavaLibraryM\\src\\main\\java\\org\\allbinary\\game\\gd\\resource\\";
    
    private final String GD = "GD";
    private final String SOUND = "Sound";
    private final String _JAVA = ".java";
    
    private final String SKIPPING_SOUND = "Skpping Sound: ";
    private final String SELECT = "select";
    private final String ERROR = "error";
    
    public void processExpressionParam(final String param, final String resourceString) {
        this.logUtil.putF(this.SOUND + param, this, this.commonStrings.PROCESS);
        
        int startIndex = param.lastIndexOf('/');
        if (startIndex < 0) {
            startIndex = param.lastIndexOf('\\');
        }
        
        if (startIndex < 0) {
            startIndex = 0;
        } else {
            startIndex++;
        }

        //int endIndex = param.lastIndexOf('.');
        final String fileAsString = param.substring(startIndex);
        
        if(fileAsString.compareTo(this.SELECT) == 0) {
            this.logUtil.putF(this.SKIPPING_SOUND + fileAsString, this, this.commonStrings.PROCESS);
            return;
        }

        if(fileAsString.compareTo(this.ERROR) == 0) {
            this.logUtil.putF(this.SKIPPING_SOUND + fileAsString, this, this.commonStrings.PROCESS);
            return;
        }

        this.logUtil.putF(this.SOUND + fileAsString, this, this.commonStrings.PROCESS);
        
        this.gdResources.playSoundAndroidResourceNameList.add(fileAsString);
        this.gdResources.playSoundResourcePathList.add(resourceString);
    }

    /** Java class component only. The resource lookup retains its original stem. */
    public static String classStem(final String resource) {
        final StringBuilder name = new StringBuilder();
        boolean start = true;
        for (int i = 0; i < resource.length(); i++) {
            final char ch = resource.charAt(i);
            if ((ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z') || (ch >= '0' && ch <= '9')) {
                name.append(start ? Character.toUpperCase(ch) : Character.toLowerCase(ch));
                start = false;
            } else {
                start = true;
            }
        }
        return name.toString();
    }

    public void process() throws Exception {

        // The resource root already includes the project path for all generation modes.
        final String soundDirectory = new File(this.gdPaths.SOUND_RESOURCES_ROOT_PATH,
                "sounds\\release\\wav").getCanonicalPath() + File.separator;
        ResourceUtil.getInstance().setLoadingPaths(soundDirectory, ".wav");
        Features.getInstance().add(GameFeatureFactory.getInstance().SOUND);



        final StringMaker stringMaker = new StringMaker();
        
        final int size = this.gdResources.playSoundAndroidResourceNameList.size();
        
        stringMaker.delete(0, stringMaker.length());
        this.logUtil.putF(stringMaker.append("Sound Total: ").appendint(size).toString(), this, this.commonStrings.PROCESS);
        
        String resource;
        for(int index = 0; index < size; index++) {
            resource = (String) this.gdResources.playSoundAndroidResourceNameList.get(index);
            
            this.logUtil.putF(resource, this, this.commonStrings.PROCESS);
            
            //final Player player = AllBinaryMediaManager.createPlayer(resource);
            final Player player = AllBinaryMediaManager.createPlayer(resource);
            final long duration = player.getDuration();
            
            final String name = GDToAllBinarySoundsGenerator.classStem(resource);
            final String newFileAsString = GDTemplateUtil.getInstance().process(this.SOUND_ORIGINAL,
                new String[] {this.GD_NAME, this.GD_FILE_NAME, this.GD_DURATION}, this.PARAMETER_NAME_ARRAY, new String[] {name, resource, Long.toString(duration)});
            
            stringMaker.delete(0, stringMaker.length());
            stringMaker.append(this.GD).append(name).append(this.SOUND);
            
            this.playSoundResourceClassNameList.add(stringMaker.toString());
            
            stringMaker.append(this._JAVA);
            
            final String fileName = stringMaker.toString();
            //logUtil.put(this.gdToolStrings.FILENAME + fileName, this, commonStrings.PROCESS);
            
            stringMaker.delete(0, stringMaker.length());
            
            final String fileName2 = this.gdPaths.getOutputPath(stringMaker.append(this.SOUND_PATH).append(fileName).toString());
                        
            this.logUtil.putF(this.gdToolStrings.FILENAME + fileName2, this, this.commonStrings.PROCESS);
            
            gdPaths.writeGeneratedFile(fileName2, newFileAsString);
        }
                
    }

}
