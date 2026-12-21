/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer;

import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.game.TiledLayer;
import org.allbinary.graphics.color.BasicColorFactory;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class PlacementAllBinaryJ2METiledLayer extends AllBinaryJ2METiledLayer {
    public PlacementAllBinaryJ2METiledLayer(final Integer dataId, final TiledLayer tiledLayer, final int[][] i_Map2DArray, final int debugColor) {
        super(dataId, tiledLayer, i_Map2DArray, debugColor);
    }

    @Override
    public void setPosition(final int x, final int y, final int z) {
        super.setPosition(x, y, z);
    }

    @Override
    public void paint(final Graphics graphics) {
        super.paint(graphics);
    }

    private final int[] colorArray = new int[] {BasicColorFactory.getInstance().@RED.intValue(), BasicColorFactory.getInstance().@GREEN.intValue(), BasicColorFactory.getInstance().@YELLOW.intValue(), BasicColorFactory.getInstance().@BLUE.intValue()};

    public void paintPlacementDebug(final Graphics graphics) {
    }

}


