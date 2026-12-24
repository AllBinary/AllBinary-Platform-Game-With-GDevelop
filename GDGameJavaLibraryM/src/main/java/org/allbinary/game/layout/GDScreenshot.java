package org.allbinary.game.layout;

/** Capture the game's published frame through the current desktop backend. */
public class GDScreenshot {
    private static GDScreenshot backend = new GDScreenshot();

    public static void install(final GDScreenshot service) {
        GDScreenshot.backend = service;
    }

    public static GDScreenshot getInstance() {
        return GDScreenshot.backend;
    }

    public void save(final String filename) throws Exception {
        throw new UnsupportedOperationException("No screenshot backend installed");
    }
}