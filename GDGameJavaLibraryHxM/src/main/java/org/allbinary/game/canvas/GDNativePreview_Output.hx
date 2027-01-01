// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.io.File;
import jre.io.FileOutputStream;
import jre.io.IOException;
import jre.io.InputStream;
import jre.net.HttpURLConnection;
import jre.net.URL;
import jre.net.URLEncoder;
import org.allbinary.logic.communication.log.LogUtil;

// A process waits when nobody reads what it prints. 
@:allow(org.allbinary.game.canvas) class GDNativePreview_Output implements Runnable {
    private final input : InputStream;
    public function new(input : InputStream) {
        this.input = input;
    }

    public function run() : Void {
        final bytes : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...4096) 0]);
        try {
            while (jre.lang.JavaNumber.promoted(this.input.read(bytes) >= 0)) {
            }
        } catch (closed : IOException) {
        }
    }

}

