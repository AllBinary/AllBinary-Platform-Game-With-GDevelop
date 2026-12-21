/*  * GDevelop to AllBinary Core  * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights  * reserved. This project is released under the MIT License.  */
/* Generated Code Do Not Modify */
package org.allbinary.gdevelop.json;

import org.json.JSONArray;
import org.json.JSONObject;

/**  *  * @author User  */
@groovy.transform.CompileStatic
public class GDIdeLayout {
    public final GDEditorSettings editorSettings;

    public final JSONArray objectsGroups;

    public GDIdeLayout(final JSONObject jsonObject) {
        final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();
        this.@editorSettings = new GDEditorSettings(jsonObject.getJSONObject(gdProjectStrings.@EDITOR_SETTINGS));
        this.@objectsGroups = jsonObject.getJSONArray(gdProjectStrings.@OBJECT_GROUPS);
    }

}


