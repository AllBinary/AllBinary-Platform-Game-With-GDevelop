/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

::GDSprite <- class(::JObject) {
    static jclassname = "GDSprite";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.sprite";
    static jinterfaces = " ";
    hasCustomCollisionMask = false;
    imageAsString = null;
    pointList = null;
    originPoint = null;
    centerPoint = null;
    polygon2dList = null;

    function initFields_GDSprite() {
        ;
        ;
        this.pointList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        ;
        this.polygon2dList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDSprite_1(jsonObject) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDSprite();
        local projectStrings = ::GDProjectStrings.getInstance_0();
        this.hasCustomCollisionMask = jsonObject.getBoolean_1(projectStrings.HAS_CUSTOM_COLLISION_MASK);
        this.imageAsString = jsonObject.getString_1(projectStrings.IMAGE);
        local jsonArray = jsonObject.getJSONArray_1(projectStrings.POINTS);
        local size = ::jcall(jsonArray, "length_0");
        for (local index = 0; (index < size); index++) {
            this.pointList.add_1(::GDPoint().jinit_GDPoint_1(jsonArray.getJSONObject_1(index)));
        }
        this.originPoint = ::GDPoint().jinit_GDPoint_1(jsonObject.getJSONObject_1(projectStrings.ORIGIN_POINTS));
        this.centerPoint = ::GDPoint().jinit_GDPoint_1(jsonObject.getJSONObject_1(projectStrings.CENTER_POINTS));
        local polygon2dJSONArray = jsonObject.getJSONArray_1(projectStrings.CUSTOM_COLLISION_MASK);
        local size2 = ::jcall(polygon2dJSONArray, "length_0");
        for (local index = 0; (index < size2); index++) {
            this.polygon2dList.add_1(::GDPolygon2d().jinit_GDPolygon2d_1(polygon2dJSONArray.getJSONArray_1(index)));
        }
        return this;
    }
}


