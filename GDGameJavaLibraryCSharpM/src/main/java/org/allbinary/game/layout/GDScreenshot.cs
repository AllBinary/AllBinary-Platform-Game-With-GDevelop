// Generated Code Do Not Modify

using System;
using System.Linq;
using File = java.io.File;

namespace org.allbinary.game.layout;

// Capture the game's published frame through the current rendering backend. 
public class GDScreenshot
{
    private static GDScreenshot backend = new GDScreenshot();
    public static void install(GDScreenshot service)
    {
        GDScreenshot.backend = service;
    }

    public static GDScreenshot getInstance()
    {
        return GDScreenshot.backend;
    }

    public virtual string desktopPath()
    {
        return new File(global::java.lang.JavaSystem.getProperty("user.home"), "Desktop").getPath();
    }

    // throws Exception
    public virtual void save(string filename)
    {
        throw new NotSupportedException("No screenshot backend installed");
    }

}

