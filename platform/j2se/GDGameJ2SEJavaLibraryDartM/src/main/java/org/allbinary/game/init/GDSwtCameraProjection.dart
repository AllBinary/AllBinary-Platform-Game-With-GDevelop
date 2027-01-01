// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.init

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/javax/microedition/lcdui/Image.dart';
import 'package:allbinary/org/allbinary/game/layer/GDCameraProjection.dart';
import 'package:allbinary/org/allbinary/game/layout/GDUtil.dart';
import 'package:allbinary/org/eclipse/swt/graphics/Transform.dart';
import 'package:allbinary/org/eclipse/swt/graphics/ImageData.dart';
import 'package:allbinary/org/microemu/device/swt/SwtMutableImage.dart';
import 'package:allbinary/org/eclipse/swt/widgets/Display.dart';
import 'package:allbinary/org/microemu/device/swt/SwtDisplayGraphics.dart';
import 'package:allbinary/org/eclipse/swt/graphics/Image.dart' as org_eclipse_swt_graphics;

class GDSwtCameraProjection extends GDCameraProjection {
    

    @override
    bool readFrame(dynamic graphics_, covariant List<int> pixels, int width, int height) {
        if (!((graphics_ is SwtDisplayGraphics))) {
            return false;
        }
        final SwtDisplayGraphics display = ((graphics_ as dynamic) as SwtDisplayGraphics);
        if (!((display.getImage() is SwtMutableImage))) {
            return false;
        }
        final SwtMutableImage image = jJavaCast<SwtMutableImage>(display.getImage());
        if (image.getWidth() < width || image.getHeight() < height) {
            return false;
        }
        final ImageData data = (jJavaCast<org_eclipse_swt_graphics.Image>(image.getImage())).getImageData();
        if (!data.palette.isDirect) {
            return false;
        }
        for (int y = 0; y < height; y++) {
            data.getPixels_2(0, y, width, pixels, jint(y * width));
        }
        final int red = data.palette.redMask;
        final int green = data.palette.greenMask;
        final int blue = data.palette.blueMask;
        if (red != 0xff0000 || green != 0xff00 || blue != 0xff) {
            final int r = Integer.numberOfTrailingZeros(red);
            final int g = Integer.numberOfTrailingZeros(green);
            final int b = Integer.numberOfTrailingZeros(blue);
            for (int i = 0; i < jint(width * height); i++) {
                final int pixel = pixels[i];
                pixels[i] = jint((((((pixel & red)) & 0xFFFFFFFF) >> ((r) & 31)) << 16) | (((((pixel & green)) & 0xFFFFFFFF) >> ((g) & 31)) << 8) | ((((pixel & blue)) & 0xFFFFFFFF) >> ((b) & 31)));
            }
        }
        return true;
    }
    

    @override
    bool viewport(dynamic graphics_, int x, int y, double scaleX, double scaleY) {
        if (!((graphics_ is SwtDisplayGraphics))) {
            return false;
        }
        final Transform transform = Transform(Display.getDefault());
        try {
            transform.setElements(scaleX, 0.0, 0.0, scaleY, jfloat((x).toDouble()), jfloat((y).toDouble()));
            (((graphics_ as dynamic) as SwtDisplayGraphics)).g.setTransform(transform);
        } finally {
            transform.dispose();
        }
        return true;
    }
    

    @override
    bool supportsSliderRotation() {
        return true;
    }
    

    @override
    void rotateSlider(dynamic graphics_, double zoom, int angle, int centerX, int centerY) {
        if (!((graphics_ is SwtDisplayGraphics))) {
            return;
        }
        final Transform matrix = Transform(Display.getDefault());
        try {
            final SwtDisplayGraphics swt_ = ((graphics_ as dynamic) as SwtDisplayGraphics);
            final GDUtil util = GDUtil.getInstance();
            final double scale = jfloat(zoom);
            matrix.setElements(scale, 0.0, 0.0, scale, jfloat(jfloat((util.SceneWindowWidth()).toDouble()) * (jfloat(1.0 - scale))) / 2.0, jfloat(jfloat((util.SceneWindowHeight()).toDouble()) * (jfloat(1.0 - scale))) / 2.0);
            matrix.translate(jfloat((centerX).toDouble()), jfloat((centerY).toDouble()));
            matrix.rotate(jfloat((angle).toDouble()));
            matrix.translate(jfloat((jint(-centerX)).toDouble()), jfloat((jint(-centerY)).toDouble()));
            swt_.g.setTransform(matrix);
        } finally {
            matrix.dispose();
        }
    }
    

    @override
    bool supportsWidthScale() {
        return true;
    }
    

    @override
    Graphics scaleWidth(dynamic graphics_, double widthScale, int originX) {
        if (!((graphics_ is SwtDisplayGraphics))) {
            return graphics_;
        }
        return WidthGraphics(((graphics_ as dynamic) as SwtDisplayGraphics), widthScale, originX);
    }
    

    @override
    void reflect(dynamic graphics_, double zoom, int y, int height) {
        if (!((graphics_ is SwtDisplayGraphics))) {
            return;
        }
        final Transform matrix = Transform(Display.getDefault());
        try {
            final GDUtil util = GDUtil.getInstance();
            final double scale = jfloat(zoom);
            matrix.setElements(scale, 0.0, 0.0, -scale, jfloat(jfloat((util.SceneWindowWidth()).toDouble()) * (jfloat(1.0 - scale))) / 2.0, jfloat(jfloat(jfloat((util.SceneWindowHeight()).toDouble()) * (jfloat(1.0 - scale))) / 2.0 + jfloat(jfloat((jint((2 * y + height))).toDouble()) * scale)));
            (((graphics_ as dynamic) as SwtDisplayGraphics)).g.setTransform(matrix);
        } finally {
            matrix.dispose();
        }
    }
    

    @override
    void transform(dynamic graphics_, double zoom) {
        if (!((graphics_ is SwtDisplayGraphics))) {
            return;
        }
        final Transform matrix = Transform(Display.getDefault());
        try {
            final GDUtil util = GDUtil.getInstance();
            final double scale = jfloat(zoom);
            matrix.setElements(scale, 0.0, 0.0, scale, jfloat(jfloat((util.SceneWindowWidth()).toDouble()) * (jfloat(1.0 - scale))) / 2.0, jfloat(jfloat((util.SceneWindowHeight()).toDouble()) * (jfloat(1.0 - scale))) / 2.0);
            (((graphics_ as dynamic) as SwtDisplayGraphics)).g.setTransform(matrix);
        } finally {
            matrix.dispose();
        }
    }
}

class WidthGraphics extends SwtDisplayGraphics {
    double scale = 0.0;
    int origin = 0;

    // Java field initializers run after the base constructor
    void initFieldsWidthGraphics() {
        
        
    }
        

        WidthGraphics(SwtDisplayGraphics graphics_, double scale, int origin) : super(graphics_.g, graphics_.getImage()) {
            this.initFieldsWidthGraphics();
            
            this.scale = scale;
            this.origin = origin;
        }
        

        @override
        void drawImage(dynamic image, int x, int y, int anchor) {
            final int sourceWidth = image.getWidth();
            final int height = image.getHeight();
            final int width = jsaturate(JMath.round(jfloat(jfloat((sourceWidth).toDouble()) * this.scale)));
            if (width <= 0) {
                return;
            }
            final int left = jint(this.origin + jsaturate(JMath.round(jfloat(jfloat((jint((x - this.origin))).toDouble()) * this.scale))));
            final int dx = ((anchor & Graphics.RIGHT) != 0 ? width : ((anchor & Graphics.HCENTER) != 0 ? width ~/ 2 : 0));
            final int dy = ((anchor & Graphics.BOTTOM) != 0 ? height : ((anchor & Graphics.VCENTER) != 0 ? height ~/ 2 : 0));
            this.g.drawImage(jJavaCast<org_eclipse_swt_graphics.Image>(image.getImage()), 0, 0, sourceWidth, height, jint(left - dx), jint(y - dy), width, height);
        }
}

