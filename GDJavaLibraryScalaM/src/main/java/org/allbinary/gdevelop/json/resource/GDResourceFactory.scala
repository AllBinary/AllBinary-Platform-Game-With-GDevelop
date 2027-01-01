/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json.resource

import _root_.org.allbinary.gdevelop.json.GDProjectStrings
import _root_.org.allbinary.string.CommonStrings
import _root_.org.allbinary.logic.communication.log.LogUtil
import _root_.org.json.JSONObject

/**  *  * @author User  */
class GDResourceFactory {
    import _root_.org.allbinary.gdevelop.json.resource.GDResourceFactory.{*}

    val logUtil : LogUtil = LogUtil.getInstance()

    val KIND : String = "kind"

    val IMAGE : String = "image"

    val AUDIO : String = "audio"

    val ATLAS : String = "atlas"

    val SPINE : String = "spine"

    val MODEL_3D : String = "model3D"

    val FONT : String = "font"

    val VIDEO : String = "video"

    val JSON : String = "json"

    val BITMAP_FONT : String = "bitmapFont"

    val TILE_MAP : String = "tilemap"

    val TILE_SET : String = "tileset"

    def get(kind : String) : String = {
        if (this.ATLAS.equals(kind)) {
            return this.ATLAS
        }
        if (this.SPINE.equals(kind)) {
            return this.SPINE
        }
        if (this.MODEL_3D.equals(kind)) {
            return this.MODEL_3D
        }
        if (kind.compareTo(this.IMAGE) == 0) {
            return this.IMAGE
        } else if (kind.compareTo(this.AUDIO) == 0) {
            return this.AUDIO
        } else if (kind.compareTo(this.FONT) == 0) {
            return this.FONT
        } else if (kind.compareTo(this.VIDEO) == 0) {
            return this.VIDEO
        } else if (kind.compareTo(this.JSON) == 0) {
            return this.JSON
        } else if (kind.compareTo(this.TILE_MAP) == 0) {
            return this.TILE_MAP
        } else if (kind.compareTo(this.TILE_SET) == 0) {
            return this.TILE_SET
        } else if (kind.compareTo(this.BITMAP_FONT) == 0) {
            return this.BITMAP_FONT
        } else {
            val commonStrings : CommonStrings = CommonStrings.getInstance()
            this.logUtil.putF(kind, this, commonStrings.CONSTRUCTOR)
            throw new RuntimeException(kind)
        }
        throw new IllegalStateException()
    }

    def create(jsonObject : JSONObject) : GDResource = {
        val kind : String = this.get(jsonObject.getString(this.KIND))
        if (((kind eq this.ATLAS) || (kind eq this.SPINE)) || (kind eq this.MODEL_3D)) {
            return new GDResource(kind, jsonObject)
        }
        if (kind eq this.IMAGE) {
            return new GDImageResource(kind, jsonObject)
        } else if (kind eq this.AUDIO) {
            return new GDAudioResource(kind, jsonObject)
        } else if (kind eq this.FONT) {
            return new GDFontResource(kind, jsonObject)
        } else if (kind eq this.VIDEO) {
            return new GDVideoResource(kind, jsonObject)
        } else if (kind eq this.JSON) {
            return new GDJsonResource(kind, jsonObject)
        } else if (kind eq this.TILE_MAP) {
            return new GDJsonResource(kind, jsonObject)
        } else if (kind eq this.TILE_SET) {
            return new GDJsonResource(kind, jsonObject)
        } else if (kind eq this.BITMAP_FONT) {
            return new GDBitmapFontResource(kind, jsonObject)
        } else {
            throw new RuntimeException(kind)
        }
        throw new IllegalStateException()
    }

}

object GDResourceFactory {
    private val instance : GDResourceFactory = new GDResourceFactory()

    /**      * @return the instance      */
    def getInstance() : GDResourceFactory = {
        return GDResourceFactory.instance
    }

}


