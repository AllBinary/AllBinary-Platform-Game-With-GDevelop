/* Generated Code Do Not Modify */
package org.allbinary.game.layout;

import java.io.File;

/** Capture the game's published frame through the current rendering backend. */
@groovy.transform.CompileStatic
public class GDScreenshot {
    private static GDScreenshot backend = new GDScreenshot();

    public static void install(final GDScreenshot service) {
        GDScreenshot.backend = service;
    }

    public static GDScreenshot getInstance() {
        return GDScreenshot.backend;
    }

    public String desktopPath() {
        return new File(System.getProperty('user.home'), 'Desktop').getPath();
    }

    public void save(final String filename) throws Exception {
        throw new UnsupportedOperationException('No screenshot backend installed');
    }

}


