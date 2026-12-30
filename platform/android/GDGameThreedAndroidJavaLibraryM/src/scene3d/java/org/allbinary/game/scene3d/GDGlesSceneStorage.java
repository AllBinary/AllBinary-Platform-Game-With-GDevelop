package org.allbinary.game.scene3d;

import android.content.SharedPreferences;

final class GDGlesSceneStorage extends GDSceneStorage {
    private final SharedPreferences preferences;

    GDGlesSceneStorage(final SharedPreferences preferences) {
        this.preferences = preferences;
    }

    @Override
    String get(final String key) {
        return this.preferences.getString(key,"");
    }

    @Override
    void put(final String key, final String value) {
        this.preferences.edit().putString(key,value).apply();
    }
}
