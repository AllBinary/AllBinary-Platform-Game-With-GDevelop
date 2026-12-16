/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

class GDInstruction : JObjectBase
{
    string typeValue;
    BasicArrayList@ parametersExpressionList;

    // Java field initializers run after the super constructor
    void jfields_GDInstruction()
    {
    
    @this.parametersExpressionList = BasicArrayListD().jinit_BasicArrayListD();
    }
    

    GDInstruction@ jinit_GDInstruction(JSONObject@ jsonObject)
    {
        this.jfields_GDInstruction();
        GDProjectStrings@ gdProjectStrings = GDProjectStrings::getInstance();
        JSONObject@ typeJSONObject = jsonObject.getJSONObject(gdProjectStrings.TYPE);
        this.typeValue = typeJSONObject.getString(gdProjectStrings.VALUE);
        JSONArray@ expressionJSONArray = jsonObject.getJSONArray(gdProjectStrings.PARAMETERS);
        int size = expressionJSONArray.length();
        for (int index = 0; index < size; index++) {
            this.parametersExpressionList.add(GDExpression().jinit_GDExpression(expressionJSONArray.getString(index)));
        }
        return this;
    }
}

