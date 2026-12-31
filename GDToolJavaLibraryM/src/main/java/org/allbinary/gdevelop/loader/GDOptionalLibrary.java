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

/**
 * A library that only some games use
 */
public class GDOptionalLibrary
{
    public final String groupId;
    public final String artifactId;
    public final String version;
    //Relative to the root folder of the project
    public final String folder;

    public GDOptionalLibrary(final String groupId, final String artifactId, final String version, final String folder)
    {
        this.groupId = groupId;
        this.artifactId = artifactId;
        this.version = version;
        this.folder = folder;
    }
}
