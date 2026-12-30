/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite

::GDPolygon2d <- class(::JObject) {
    static jclassname = "GDPolygon2d";
    static jpackage = "org.allbinary.gdevelop.extensions.builtin.sprite";
    static jinterfaces = " ";
    pointList = null;

    function initFields_GDPolygon2d() {
        this.pointList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_GDPolygon2d_1(jsonArray) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GDPolygon2d();
        local pointFactory = ::PointFactory.getInstance_0();
        local projectStrings = ::GDProjectStrings.getInstance_0();
        local size = ::jcall(jsonArray, "length_0");
        local jsonObject = null;
        for (local index = 0; (index < size); index++) {
            jsonObject = jsonArray.getJSONObject_1(index);
            this.pointList.add_1(pointFactory.createXY_2(jsonObject.getInt_1(projectStrings.X), jsonObject.getInt_1(projectStrings.Y)));
        }
        return this;
    }
}


