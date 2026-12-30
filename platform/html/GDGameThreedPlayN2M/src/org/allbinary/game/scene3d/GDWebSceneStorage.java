package org.allbinary.game.scene3d;

import playn.core.Platform;

final class GDWebSceneStorage extends GDSceneStorage {
    private final Platform platform;

    GDWebSceneStorage(final Platform platform) {
        this.platform = platform;
    }

    @Override
    String get(final String key) {
        return this.platform.storage().getItem(key);
    }

    @Override
    void put(final String key, final String value) {
        this.platform.storage().setItem(key,value);
    }
}
