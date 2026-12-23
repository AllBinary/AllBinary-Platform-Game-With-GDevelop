/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package org.allbinary.gdevelop.loader;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

/**
 *
 * @author User
 */
public class GDToolStrings {
    
    private static final GDToolStrings instance = new GDToolStrings();

    /**
     * @return the instance
     */
    public static GDToolStrings getInstance() {
        return GDToolStrings.instance;
    }

    protected final LogUtil logUtil = LogUtil.getInstance();
    private final CommonStrings commonStrings = CommonStrings.getInstance();

    public final String FILENAME = "fileName: ";
    
    public final String ASSET_PREFIX = "assets\\";
    
    public final String JSON = "json";
    public final String JAVA = "java";
    public final String PNG = "png";
    public final String DAT = "dat";
    public final String OGG = "ogg";
    public final String TXT = "txt";
    public final String HTML = "html";
    public final String _GLSL = "_glsl";
    
    public final String XML = "xml";
    public final String _XML = ".xml";
    public final String _JSON = ".json";
    public final String _SVG = ".svg";
    public final String _T = ".t";
    
    public final String _BLANK_ = "BLANK";
    public final String _TOUCH_ = "TOUCH";

    public final String BUTTON = "button";
    
    public final String _OBJ = "_obj";
    public final String _MTL = "_mtl";
    public final String _MD2 = "_md2";
    public final String BLANK = "blank";
    
    public final String UNDERSCORE_0 = CommonSeps.getInstance().UNDERSCORE + "0";
    
    public final String RESOURCE_0 = "        resourceUtil.addResource(";
    
    public final String GD_RESOURCE = "gdResources.";
    public final String _RESOURCE = ", ";
    
    public final String RESOURCE_1 = "Integer.valueOf(androidResources.raw.";
    public final String RESOURCE_2 = "));";

    public final String SOUND_RESOURCE = ".getInstance().getResource(), ";
    
    public final String GD_CURRENT_LAYOUT_INDEX = "<GD_CURRENT_INDEX>";
    public final String GD_EXTERNAL_LAYOUT_INDEX = "<GD_EXTERNAL_LAYOUT_INDEX>";
    public final String GD_CREATE_INSTANCE_INDEX = "<GD_CREATE_INSTANCE_INDEX>";
    public final String GD_EXTERNAL_BATCH_SIZE = "<GD_EXTERNAL_BATCH_SIZE>";
    public final String GD_NODE_IDS = "<GD_NODE_IDS>";

    public final String NOT_USED_FOR_THREED_GAMES = "Not Used For Threed Games ";

    public final String LESS_THAN_ESCAPE_CODE = "&lt;";
    public final String LESS_THAN = "<";

    private final StringUtil stringUtil = StringUtil.getInstance();
    
    public BasicArrayList getExtensions(final BasicArrayList threedFileList, final String resource) {
        final BasicArrayList stringList = new BasicArrayListD();
        final int size = threedFileList.size();
        AbFile file;
        int startIndex;
        String path;
        for(int index = 0; index < size; index++) {
            file = (AbFile) threedFileList.get(index);
            path = file.getPath();
            startIndex = path.indexOf(resource);
            //logUtil.putF(resource + "TWB: " + path, this, commonStrings.PROCESS);
            if(startIndex >= 0) {
                if(path.indexOf(this._OBJ) >= 0) {
                    stringList.add(_OBJ);
                } else if(path.indexOf(this._MTL) >= 0) {
                    stringList.add(_MTL);
                } else if(path.indexOf(this._MD2) >= 0) {
                    stringList.add(this._MD2);
                } else if(path.endsWith(this._GLSL)) {
                    stringList.add(this._GLSL);
                } else if(path.endsWith(this.PNG)) {
                    stringList.add(this.stringUtil.EMPTY_STRING);
                } else if(resource.indexOf(this._T) >= 0) {
                    stringList.add(this.stringUtil.NULL_STRING);
                } else if(path.endsWith(this.DAT)) {
                    stringList.add(this.stringUtil.NULL_STRING);
                } else if(path.endsWith(this.OGG)) {
                    stringList.add(this.stringUtil.NULL_STRING);
                } else if(path.endsWith(this.TXT)) {
                    stringList.add(this.stringUtil.NULL_STRING);
                } else if(path.endsWith(this.HTML)) {
                    stringList.add(this.stringUtil.NULL_STRING);
                } else {
                    stringList.add(this.stringUtil.NULL_STRING);
                }
            }
        }

        return stringList;
    }
    
}
