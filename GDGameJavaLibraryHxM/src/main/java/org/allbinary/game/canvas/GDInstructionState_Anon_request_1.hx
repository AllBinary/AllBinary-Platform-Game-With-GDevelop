// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import jre.io.ByteArrayOutputStream;
import jre.io.InputStream;
import jre.io.OutputStream;
import jre.net.HttpURLConnection;
import jre.net.URL;
import jre.util.ArrayList;
import jre.util.ArrayDeque;
import jre.util.HashMap;
import jre.util.Iterator;
import jre.util.HashSet;
import jre.util.Random;
import jre.util.WeakHashMap;
import jre.util.concurrent.ConcurrentLinkedQueue;
import javax.microedition.lcdui.Canvas;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layer.GDStrokeSurface;
import org.allbinary.game.layer.GDLightMap;
import org.allbinary.game.layer.GDRichText;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.game.layer.GDViewControl;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.GDWorldImage;
import org.allbinary.game.layer.GDButtonEffect;
import org.allbinary.game.layer.GDBitmapText;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layout.GDPointer;
import org.allbinary.graphics.GPoint;
import org.allbinary.math.RectangleCollisionUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
using StringTools;
using jre.lang.JavaStringMethods;

@:allow(org.allbinary.game.canvas) class GDInstructionState_Anon_request_1 implements Runnable {
    public var url : String;
    public var method : String;
    public var contentType : String;
    public var body : String;
    public var token : Int;
    public var result : String;
    public var continuation : haxe.ds.Vector<GDNode>;
    public var error : String;
    public var jouter : GDInstructionState;
    public function new(url : String, method : String, contentType : String, body : String, token : Int, result : String, continuation : haxe.ds.Vector<GDNode>, error : String, jouter : GDInstructionState) {
        this.url = url;
        this.method = method;
        this.contentType = contentType;
        this.body = body;
        this.token = token;
        this.result = result;
        this.continuation = continuation;
        this.error = error;
        this.jouter = jouter;
    }

    public function run() : Void {
        try {
            final connection : HttpURLConnection = (cast new URL(url).openConnection() : HttpURLConnection);
            var jfin_N67235 : Int = 0; var jfinExc_N67235 : Dynamic = null;
            do {
                try {
                {
                connection.setConnectTimeout(10000);
                connection.setReadTimeout(15000);
                connection.setRequestMethod(((method.length == 0) ? "GET" : method));
                connection.setRequestProperty("Content-Type", ((contentType.length == 0) ? "application/x-www-form-urlencoded" : contentType));
                if (!(body.length == 0) && !("GET".toLowerCase() == connection.getRequestMethod().toLowerCase())) {
                    connection.setDoOutput(true);
                    {
                        final output : OutputStream = connection.getOutputStream();
                        var jtrP2 : haxe.Exception = null;
                        var jfin_N67602 : Int = 0; var jfinExc_N67602 : Dynamic = null;
                        do {
                            try {
                            try {
                            output.write(jre.lang.JavaString.getBytes(body, "UTF-8"));
                        } catch (jtrT2 : haxe.Exception) {
                            jtrP2 = jtrT2;
                            throw jtrT2;
                        }
                            } catch (jfinx_N67602 : Dynamic) { jfin_N67602 = 1; jfinExc_N67602 = jfinx_N67602; }
                        } while (false);
                        {
                            if (output != null) {
                                if (jtrP2 != null) {
                                    try {
                                        output.close();
                                    } catch (jtrX2 : haxe.Exception) {
                                        jre.lang.JavaException.suppress(jtrP2, jtrX2);
                                    }
                                } else {
                                    output.close();
                                }
                            }
                        }
                        if (jfin_N67602 == 1) throw jfinExc_N67602;
                    }
                }
                {
                    final input : InputStream = connection.getInputStream();
                    var jtrP1 : haxe.Exception = null;
                    var jfin_N67870 : Int = 0; var jfinExc_N67870 : Dynamic = null;
                    do {
                        try {
                        try {
                        final data : ByteArrayOutputStream = new ByteArrayOutputStream();
                        final buffer : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...4096) 0]);
                        var length : Int = 0;
                        while (((length = input.read(buffer))) != -1) {
                            data.write(buffer, 0, length);
                        }
                        jouter.responses.add(new GDInstructionState_Response(token, result, data.toString("UTF-8"), continuation));
                    } catch (jtrT1 : haxe.Exception) {
                        jtrP1 = jtrT1;
                        throw jtrT1;
                    }
                        } catch (jfinx_N67870 : Dynamic) { jfin_N67870 = 1; jfinExc_N67870 = jfinx_N67870; }
                    } while (false);
                    {
                        if (input != null) {
                            if (jtrP1 != null) {
                                try {
                                    input.close();
                                } catch (jtrX1 : haxe.Exception) {
                                    jre.lang.JavaException.suppress(jtrP1, jtrX1);
                                }
                            } else {
                                input.close();
                            }
                        }
                    }
                    if (jfin_N67870 == 1) throw jfinExc_N67870;
                }
            }
                } catch (jfinx_N67235 : Dynamic) { jfin_N67235 = 1; jfinExc_N67235 = jfinx_N67235; }
            } while (false);
            {
                connection.disconnect();
            }
            if (jfin_N67235 == 1) throw jfinExc_N67235;
        } catch (problem : haxe.Exception) {
            jouter.responses.add(new GDInstructionState_Response(token, error, Std.string(problem), continuation));
        }
    }

}

