// Generated Code Do Not Modify
// ignore_for_file: unused_import, unnecessary_import, unused_local_variable, unnecessary_null_comparison, unnecessary_cast, duplicate_import, unused_element, unused_field, dead_code, unnecessary_type_check
// package org.allbinary.game.layer

import 'package:allbinary/allbinary_java.dart';
import 'package:allbinary/javax/microedition/lcdui/Graphics.dart';
import 'package:allbinary/org/allbinary/game/canvas/GDProjectEditor.dart';
import 'package:allbinary/org/allbinary/game/layer/AllBinaryGameLayerManager.dart';
import 'package:allbinary/org/allbinary/game/layer/GDCameraProjection.dart';
import 'package:allbinary/org/allbinary/game/layer/GDGameLayer.dart';

// Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
class GDRenderView {
    static final GDRenderView EMPTY = GDRenderView();
    late AllBinaryGameLayerManager layers;
    int left = 0;
    int top = 0;
    int width = 0;
    int height = 0;
    late String excluded;
    dynamic projectPart;

    // Java field initializers run after the base constructor
    void initFieldsGDRenderView() {
    this.layers = AllBinaryGameLayerManager.getNullInstance();
    this.left = 0;
    this.top = 0;
    this.width = 0;
    this.height = 0;
    this.excluded = "";
    this.projectPart = "";
    }

    GDRenderView() {
        this.initFieldsGDRenderView();
    }
    

    void showProject(dynamic part, int width, int height) {
        this.width = width;
        this.height = height;
        this.projectPart = part;
    }
    

    void capture(AllBinaryGameLayerManager layers, int left, int top, int width, int height, String excluded) {
        this.layers = layers;
        this.left = left;
        this.top = top;
        this.width = width;
        this.height = height;
        this.excluded = excluded;
    }
    

    bool paint(dynamic graphics, int x, int y, int width, int height) {
        if (this.projectPart.length > 0) {
            final int color = graphics.getColor();
            GDProjectEditor.getInstance().paintPart(graphics, this.projectPart, x, y, this.width, this.height);
            graphics.setColor(color);
            return true;
        }
        if (this.width <= 0 || this.height <= 0 || width <= 0 || height <= 0) {
            return false;
        }
        final int clipX = graphics.getClipX();
        final int clipY = graphics.getClipY();
        final int clipW = graphics.getClipWidth();
        final int clipH = graphics.getClipHeight();
        if (x >= jint(clipX + clipW) || y >= jint(clipY + clipH) || jint(x + width) <= clipX || jint(y + height) <= clipY) {
            return true;
        }
        final GDCameraProjection projection = GDCameraProjection.getInstance();
        final int saved = projection.clipViewport(graphics, x, y, width, height);
        bool mapped = false;
        try {
            mapped = projection.viewport(graphics, x, y, jfloat(jfloat((width).toDouble()) / jfloat((this.width).toDouble())), jfloat(jfloat((height).toDouble()) / jfloat((this.height).toDouble())));
            if (!mapped) {
                return false;
            }
            for (int i = jint(this.layers.getSize() - 1); i >= 0; i--) {
                if (!((this.layers.getLayerAt(i) is GDGameLayer))) {
                    continue;
                }
                final GDGameLayer item = jJavaCast<GDGameLayer>(this.layers.getLayerAt(i));
                if (!item.isVisible() || item.isDestroyed() || !identical(item.renderView, GDRenderView.EMPTY) || (this.excluded == item.gdObject.name)) {
                    continue;
                }
                item.paintView(graphics, this.left, this.top, true);
            }
        } finally {
            if (mapped) {
                projection.transform(graphics, 1.0);
            }
            projection.restoreViewport(graphics, saved, clipX, clipY, clipW, clipH);
        }
        return true;
    }
}

