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

import java.io.File;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.BufferedWriterUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.BasicArrayList;
import org.json.JSONObject;

/**
 * Writes the two poms that list the optional libraries of the game: a jar module with the dependencies and a pom that builds them.
 * The other poms only name those two and stay the same for every game.
 */
public class GDToOptionalLibrariesPomGenerator
{
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();
    private final BufferedWriterUtil bufferedWriterUtil = BufferedWriterUtil.getInstance();
    private final GDPaths gdPaths = GDPaths.getInstance();
    private final GDToolStrings gdToolStrings = GDToolStrings.getInstance();

    private final String[] PROJECT_ARRAY = {"GDGameOptionalLibrariesJavaLibraryM", "GDGameOptionalLibrariesP"};
    private final String TEMPLATE = "\\pom.xsl";
    private final String POM = "\\pom.xml";
    private final String LIBRARY = "library";
    private final String[] LIBRARY_ATTRIBUTE_NAME_ARRAY = {"groupId", "artifactId", "version", "folder"};
    private final String LINE_FEED = "\n";
    private final String WINDOWS_LINE_END = "\r\n";

    public void process(final JSONObject gameAsConfigurationJSONObject) throws Exception
    {
        //Only the Java projects use these poms so far
        if (!this.gdPaths.language.isJava() || this.gdPaths.testExtension) {
            return;
        }

        final BasicArrayList list = GDOptionalLibrarySelection.getInstance().process(gameAsConfigurationJSONObject);
        final GDTemplateData templateData = new GDTemplateData();
        final int size = list.size();
        for (int index = 0; index < size; index++) {
            final GDOptionalLibrary library = (GDOptionalLibrary) list.get(index);
            templateData.add(this.LIBRARY, this.LIBRARY_ATTRIBUTE_NAME_ARRAY, new String[] {library.groupId, library.artifactId, library.version, library.folder});
        }

        final int size2 = this.PROJECT_ARRAY.length;
        for (int index = 0; index < size2; index++) {
            this.process(this.PROJECT_ARRAY[index], templateData);
        }
    }

    private void process(final String project, final GDTemplateData templateData) throws Exception
    {
        final String template = this.gdPaths.ROOT_PATH + project + this.TEMPLATE;
        final String fileName = this.gdPaths.GEN_PATH + project + this.POM;
        final String pom = GDTemplateUtil.getInstance().process(template, templateData).replace(this.LINE_FEED, this.WINDOWS_LINE_END);

        //Git and Maven should only see a change when the libraries changed
        final File file = new File(fileName);
        if (file.exists() && pom.equals(new String(Files.readAllBytes(file.toPath()), StandardCharsets.UTF_8))) {
            return;
        }

        this.logUtil.putF(this.gdToolStrings.FILENAME + fileName, this, this.commonStrings.PROCESS);
        this.bufferedWriterUtil.overwrite(fileName, pom);
    }
}
