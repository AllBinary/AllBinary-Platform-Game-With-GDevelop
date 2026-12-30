// Generated Code Do Not Modify
package org.allbinary.game.layer;

import jre.util.HashMap;
import javax.microedition.lcdui.Image;

@:allow(org.allbinary.game.layer) class GDSkeletalSprite_Texture {
    public final width : Int;
    public final height : Int;
    public final pixels : haxe.ds.Vector<Int>;
    public function new(asset : String) {
        final source : Image = GDWorldImage.load(asset);
        this.width = source.getWidth();
        this.height = source.getHeight();
        this.pixels = haxe.ds.Vector.fromArrayCopy([for (index in 0...this.width * this.height) 0]);
        source.getRGB(this.pixels, 0, this.width, 0, 0, this.width, this.height);
    }

}

