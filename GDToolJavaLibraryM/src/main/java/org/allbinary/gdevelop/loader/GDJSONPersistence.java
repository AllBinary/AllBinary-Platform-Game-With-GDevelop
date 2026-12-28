/*
 * AllBinary Open License Version 1
 * Copyright (c) 2022 AllBinary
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

import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.math.BigInteger;
import java.security.MessageDigest;
import java.util.Locale;

import org.allbinary.logic.io.StreamUtil;

import org.json.JSONObject;
import org.json.JSONArray;
import org.json.JSONTokener;

/**
 *
 * @author User
 */
public class GDJSONPersistence {
    private static final String JUKEBOX = "0b942f5483a2dce2a7caf934758b33aa01bda79aaf7abcf383169e9a3725cf2b";
    private static final String JUKEBOX_CURRENT = "666a1ca968500531efdde7b32d0f1d751d9ed3a5e41ae738531531d666052e0e";
    private static final int JUKEBOX_LINK_COUNT = 3;
    private static final String WALL_SLIDING = "c77e3b93af4c7701b43be541e3429f9c580ce867a55d2c6dd60fac7c66702f97";
    private static final int WALL_SLIDING_LINK_COUNT = 1;

    private static boolean hasUrl(final String value) {
        final String text = value.toLowerCase(Locale.ROOT);
        return text.contains("https://") || text.contains("http://");
    }

    private static int omitLinks(final JSONObject object) throws Exception {
        int removed = 0;
        final JSONArray keys = object.names();
        if (keys == null) { return 0; }
        for (int i = 0; i < keys.length(); i++) {
            final String key = keys.getString(i);
            final Object value = object.get(key);
            if (value instanceof JSONObject) {
                removed += GDJSONPersistence.omitLinks((JSONObject) value);
            } else if (value instanceof JSONArray) {
                final JSONArray source = (JSONArray) value;
                final JSONArray retained = new JSONArray();
                for (int j = 0; j < source.length(); j++) {
                    final Object element = source.get(j);
                    if (element instanceof JSONObject) {
                        final JSONObject child = (JSONObject) element;
                        final JSONObject type = child.optJSONObject("type");
                        if ("actions".equals(key) && type != null && "LaunchFile".equals(type.optString("value"))) {
                            removed++;
                            continue;
                        }
                        removed += GDJSONPersistence.omitLinks(child);
                    }
                    retained.put(element instanceof String && GDJSONPersistence.hasUrl((String) element) ? "" : element);
                }
                object.put(key, retained);
            } else if (value instanceof String && GDJSONPersistence.hasUrl((String) value)) {
                object.put(key, "");
            }
        }
        return removed;
    }

    // The digest and expected number of external actions must both match the reviewed project.
    static JSONObject parse(final byte[] bytes, final String offlineHash) throws Exception {
        final boolean wallSliding = GDJSONPersistence.WALL_SLIDING.equals(offlineHash);
        if (!offlineHash.isEmpty()) {
            final byte[] digest = MessageDigest.getInstance("SHA-256").digest(bytes);
            final String actual = String.format(Locale.ROOT, "%064x", new BigInteger(1, digest));
            if (!actual.equals(offlineHash) || !(wallSliding || actual.equals(GDJSONPersistence.JUKEBOX)
                    || actual.equals(GDJSONPersistence.JUKEBOX_CURRENT))) {
                throw new IllegalArgumentException("Unreviewed offline project");
            }
        }
        final JSONObject project = (JSONObject) new JSONTokener(new String(bytes)).nextValue();
        if (!offlineHash.isEmpty()) {
            final int count = GDJSONPersistence.omitLinks(project);
            final String result = project.toString().replace("\\/", "/");
            final int expected = wallSliding ? GDJSONPersistence.WALL_SLIDING_LINK_COUNT : GDJSONPersistence.JUKEBOX_LINK_COUNT;
            if (count != expected || result.contains("LaunchFile") || GDJSONPersistence.hasUrl(result)) {
                throw new IllegalArgumentException("Unexpected external reference in offline project");
            }
            System.out.println("Offline in-memory export " + offlineHash + " omitted " + count + " LaunchFile actions");
        }
        return project;
    }
    
    private static final GDJSONPersistence instance = new GDJSONPersistence();

    /**
     * @return the instance
     */
    public static GDJSONPersistence getInstance() {
        return GDJSONPersistence.instance;
    }

    private final GDPaths gdPaths = GDPaths.getInstance();    
    private final GDToolStrings gdToolStrings = GDToolStrings.getInstance();
    
    public JSONObject load() throws Exception {
        
        final StreamUtil streamUtil = StreamUtil.getInstance();
        final SharedBytes sharedBytes = SharedBytes.getInstance();
        sharedBytes.outputStream.reset();
        
        try (final FileInputStream inputStream = new FileInputStream(this.gdPaths.GAME_JSON_PATH)) {
            final byte[] bytes = streamUtil.getByteArray(inputStream, sharedBytes.outputStream, sharedBytes.byteArray);
            return GDJSONPersistence.parse(bytes, System.getProperty("gd.offline.omitLaunchFile", ""));
        }
    }
    
    public void save(final String saveFilePath, final JSONObject gameAsConfigurationJSONObject) throws Exception {
        final String jsonAsString = gameAsConfigurationJSONObject.toString(2);
        this.save(saveFilePath, jsonAsString);
    }

    public void save(final String saveFilePath, final String jsonAsString) throws Exception {
        
        final byte[] byteArray = jsonAsString.getBytes();
        
        System.out.println("Saving bytes: " + byteArray.length);
        
        final FileOutputStream outputStream = new FileOutputStream(saveFilePath);
                
        outputStream.write(byteArray);
        
        outputStream.flush();
        
        outputStream.close();
    }

}
