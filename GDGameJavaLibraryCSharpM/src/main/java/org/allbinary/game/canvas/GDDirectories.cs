// Generated Code Do Not Modify

using System;
using System.Linq;
using FileSystem = org.allbinary.logic.io.file.FileSystem;

namespace org.allbinary.game.canvas;

// Host capability for the synchronous, single-directory GDevelop action. 
public class GDDirectories
{
    public const string OK = "ok";
    public const string ERROR = "error";
    private static GDDirectories service = new GDDirectories();
    public static void install(GDDirectories service)
    {
        GDDirectories.service = service;
    }

    public static GDDirectories getInstance()
    {
        return GDDirectories.service;
    }

    public virtual string desktopPath()
    {
        return FileSystem.DesktopPath();
    }

    public virtual string documentsPath()
    {
        return "";
    }

    public virtual bool makeDirectory(string path)
    {
        return false;
    }

}

