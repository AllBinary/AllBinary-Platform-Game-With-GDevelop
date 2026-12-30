package org.allbinary.game.scene3d;

/** The disconnected store reads as empty and rejects writes. */
class GDSceneStorage {
    String get(final String key) {
        return "";
    }

    void put(final String key, final String value) {
        throw new IllegalStateException("Scene storage is not connected");
    }
}
