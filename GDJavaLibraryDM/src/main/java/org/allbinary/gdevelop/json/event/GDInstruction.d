/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_json_event_GDInstruction;

import jall;
static import org_allbinary_gdevelop_json_GDProjectStrings;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_util_BasicArrayListD;
static import org_json_JSONArray;
static import org_json_JSONObject;
static import org_allbinary_gdevelop_json_event_GDExpression;

class GDInstruction : JObjectBase
{
    alias GDProjectStrings = org_allbinary_gdevelop_json_GDProjectStrings.GDProjectStrings;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias BasicArrayListD = org_allbinary_util_BasicArrayListD.BasicArrayListD;
    alias JSONArray = org_json_JSONArray.JSONArray;
    alias JSONObject = org_json_JSONObject.JSONObject;
    alias GDExpression = org_allbinary_gdevelop_json_event_GDExpression.GDExpression;
    string typeValue;
    BasicArrayList parametersExpressionList;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDInstruction()
{
    this.parametersExpressionList = new BasicArrayListD();
}
    

    this(JSONObject jsonObject)
    {
        this.jfields_GDInstruction();
        GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        JSONObject typeJSONObject = jsonObject.getJSONObject(gdProjectStrings.TYPE);
        this.typeValue = typeJSONObject.getString(gdProjectStrings.VALUE);
        JSONArray expressionJSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS);
        int size = expressionJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.parametersExpressionList.add(new GDExpression(expressionJSONArray.getString(index)));
        }
    }
}

