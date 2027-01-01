/*
 * AllBinary Open License Version 1
 * Copyright (c) 2026 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 * 
 */
package org.allbinary.gdevelop.loader;

import java.util.Hashtable;

import org.allbinary.gdevelop.json.GDProjectStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Finds the optional libraries that a game uses from its game.json. It does not know Maven, so a loader of modules for another platform
 * (for example a browser preview) can use the same list.
 */
public class GDOptionalLibrarySelection
{
    private static final GDOptionalLibrarySelection instance = new GDOptionalLibrarySelection();

    /**
     * @return the instance
     */
    public static GDOptionalLibrarySelection getInstance() {
        return GDOptionalLibrarySelection.instance;
    }

    private final GDProjectStrings gdProjectStrings = GDProjectStrings.getInstance();

    private final String GROUP_ID = "org.allbinary.game.gd";
    private final String VERSION = "1.0.0-SNAPSHOT";

    private final String CAMERAS = "cameras";
    private final String WORLD = "world";
    private final String TYPE = "type";

    private final String FREE_TYPE = "freeType";

    //The library for properties/freeType
    private final GDOptionalLibrary FREE_TYPE_LIBRARY = new GDOptionalLibrary(this.GROUP_ID, "GDGameOpenGLFreeTypeJavaLibrary", this.VERSION, "GDGameOpenGLFreeTypeJavaLibraryM");

    //The library for each properties/cameras/world/type
    private final Hashtable<String, GDOptionalLibrary> worldHashtable = new Hashtable<String, GDOptionalLibrary>();
    private final Hashtable<String, GDOptionalLibrary> adapters = new Hashtable<String, GDOptionalLibrary>();

    /** Add named providers to the in-memory project for a single generator invocation. */
    public void selectForBuild(final JSONObject project, final String libraries) {
        if (libraries.trim().isEmpty()) { return; }
        final JSONObject properties=project.getJSONObject(this.gdProjectStrings.PROPERTIES);
        if (!properties.has("gdGameLibraries")) { properties.put("gdGameLibraries",new JSONArray()); }
        final JSONArray requested=properties.getJSONArray("gdGameLibraries");
        for (final String item : libraries.split(",")) {
            final String name=item.trim();
            if (!this.adapters.containsKey(name)) { throw new IllegalArgumentException("Unknown GDGames library "+name); }
            boolean present=false;
            for (int i=0;i<requested.length();i++) {
                if (name.equals(requested.getString(i))) { present=true; break; }
            }
            if (!present) { requested.put(name); }
        }
    }

    private GDOptionalLibrarySelection() {
        for (final String name : new String[]{"Jolt","PartialFromJolt","JBox2D","PartialFromBox2D",
                "Recast4j","PartialFromRecast","Spine","PartialFromSpine"}) {
            final String artifact = "GDGame" + name + "JavaLibrary";
            this.adapters.put(name,new GDOptionalLibrary(this.GROUP_ID,artifact,this.VERSION,artifact+"M"));
        }
        //The project editor of abgdeditor/apps/editor. Its folder is next to the root folder of the project
        this.adapters.put("ProjectEditor", new GDOptionalLibrary(this.GROUP_ID, "GDProjectEditorJavaLibrary", this.VERSION, "../abgdeditor/GDProjectEditorJavaLibraryM"));
        //An OpenGL build of a game with the font file gd_font_ttf selects it with -Dgd.libraries=FreeTypeFont. It is not in game.json, since a build without OpenGL can not use it
        this.adapters.put("FreeTypeFont", this.FREE_TYPE_LIBRARY);
        this.worldHashtable.put("forest", new GDOptionalLibrary(this.GROUP_ID, "GDGameForestWorldJavaLibrary", this.VERSION, "GDGameForestWorldJavaLibraryM"));
    }

    /**
     * @return a GDOptionalLibrary for each library that the game uses
     */
    public BasicArrayList process(final JSONObject gameAsConfigurationJSONObject) throws Exception {
        final BasicArrayList list = new BasicArrayListD();
        final JSONObject propertiesJSONObject = gameAsConfigurationJSONObject.getJSONObject(this.gdProjectStrings.PROPERTIES);
        this.addWorlds(propertiesJSONObject.optJSONArray(this.CAMERAS), list);
        if (propertiesJSONObject.has("gdGameLibraries")) {
            final JSONArray requested = propertiesJSONObject.getJSONArray("gdGameLibraries");
            for (int index = 0; index < requested.length(); index++) {
                final String name = requested.getString(index);
                if (!this.adapters.containsKey(name)) {
                    throw new IllegalArgumentException("Unknown GDGames library " + name);
                }
                final GDOptionalLibrary adapter = this.adapters.get(name);
                if (!list.contains(adapter)) { list.add(adapter); }
            }
        }
        if (propertiesJSONObject.optJSONObject(this.FREE_TYPE) != null && !list.contains(this.FREE_TYPE_LIBRARY)) {
            list.add(this.FREE_TYPE_LIBRARY);
        }
        return list;
    }

    private void addWorlds(final JSONArray camerasJSONArray, final BasicArrayList list) throws Exception {
        if (camerasJSONArray == null) {
            return;
        }
        final int size = camerasJSONArray.length();
        for (int index = 0; index < size; index++) {
            final JSONObject worldJSONObject = camerasJSONArray.getJSONObject(index).optJSONObject(this.WORLD);
            if (worldJSONObject == null) {
                continue;
            }
            final String type = worldJSONObject.optString(this.TYPE);
            final GDOptionalLibrary library = this.worldHashtable.get(type);
            if (library == null) {
                throw new Exception(new StringMaker().append("game.json properties/cameras has a world with the unknown type: '").append(type)
                    .append("' known types: ").append(this.worldHashtable.keySet().toString()).toString());
            }
            if (!list.contains(library)) {
                list.add(library);
            }
        }
    }
}
