/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.game.layer.behavior;

import javax.microedition.lcdui.Graphics;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.util.BasicArrayList;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class DestroyOutsideBehavior extends GDBehavior {
    // Object positions are in scene coordinates even when the physical canvas is smaller.
    private final GDUtil gdUtil = GDUtil.getInstance();

    @Override
    public boolean process(final BasicArrayList gameLayerList, final int index, final Graphics graphics) {
        return this.process(gameLayerList, index, graphics, 0);
    }

    public boolean process(final BasicArrayList gameLayerList, final int index, final Graphics graphics, final double border) {
        return this.process(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight());
    }

    public boolean process(final BasicArrayList gameLayerList, final int index, final Graphics graphics, final double border, final int sceneWidth, final int sceneHeight) {
        final GDGameLayer gameLayer = ((GDGameLayer) gameLayerList.get(index));
        final GDObject gdObject = gameLayer.@gdObject;
        if (gdObject == null) {
            return false;
        }
        if (gdObject.@xP > sceneWidth + gdObject.Width(graphics) + border) {
            return true;
        }
        if (gdObject.@yP > sceneHeight + gdObject.Height(graphics) + border) {
            return true;
        }
        if (gdObject.@yP + gdObject.Height(graphics) < -border) {
            return true;
        }
        if (gdObject.@xP + gdObject.Width(graphics) < -border) {
            return true;
        }
        return false;
    }

    public int SceneWindowWidth() {
        return this.gdUtil.SceneWindowWidth();
    }

    public int SceneWindowHeight() {
        return this.gdUtil.SceneWindowHeight();
    }

}


