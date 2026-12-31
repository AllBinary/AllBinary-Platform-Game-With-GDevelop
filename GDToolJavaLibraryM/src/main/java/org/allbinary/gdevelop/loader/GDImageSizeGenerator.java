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

import java.awt.Dimension;
import java.util.Iterator;

import java.io.IOException;

import javax.imageio.ImageIO;
import javax.imageio.ImageReader;
import javax.imageio.stream.ImageInputStream;

import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.io.file.AbFileNativeUtil;
import org.allbinary.logic.io.file.FileListFetcher;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

/**
 *
 * @author User
 */
public class GDImageSizeGenerator {

    private final CommonSeps commonSeps = CommonSeps.getInstance();
    private final GDPaths gdPaths = GDPaths.getInstance();
    private final GDToolStrings gdToolStrings = GDToolStrings.getInstance();

    public BasicArrayList process() throws IOException {
        final FileListFetcher fileListFetcher = FileListFetcher.getInstance();
        final BasicArrayList files = fileListFetcher.getFiles(this.gdPaths.TWOD_RESOURCES_PATH);
        return this.process(files);
    }

    /** Only reads the start of the file and not the image */
    private Dimension getSize(final AbFile abFile) throws IOException {
        try (ImageInputStream inputStream = ImageIO.createImageInputStream(AbFileNativeUtil.get(abFile))) {
            final Iterator<ImageReader> readers = ImageIO.getImageReaders(inputStream);
            if (!readers.hasNext()) {
                throw new IOException("Not an image: " + abFile.getAbsolutePath());
            }
            final ImageReader reader = readers.next();
            try {
                reader.setInput(inputStream);
                return new Dimension(reader.getWidth(0), reader.getHeight(0));
            } finally {
                reader.dispose();
            }
        }
    }

    public BasicArrayList process(final BasicArrayList files) throws IOException {
        
        final BasicArrayList list = new BasicArrayListD();
        
        final StringMaker stringMaker = new StringMaker();
        AbFile abFile;
        final int size = files.size();
        int arrayIndex = 0;
        for(int index = 0; index < size; index++) {
            abFile = (AbFile) files.get(index);
            if(abFile.isDirectory()) {
                
            } else {
                if(abFile.getAbsolutePath().endsWith(this.gdToolStrings.PNG)) {
                    final Dimension dimension = this.getSize(abFile);
                    final String name = abFile.getName().substring(0, abFile.getName().length() - 4).toUpperCase();
                    stringMaker.appendint(arrayIndex).append(name).append(this.commonSeps.SPACE).appendint(dimension.width)
                        .append(this.commonSeps.COMMA).append(this.commonSeps.SPACE).appendint(dimension.height).append(this.commonSeps.NEW_LINE);
                    final GDResource gdResource = new GDResource(name, dimension.width, dimension.height);
                    list.add(gdResource);
                    arrayIndex++;
                }
            }
        }
        
        System.out.println(stringMaker.toString());
        
        return list;
    }

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) throws IOException {
        GDPaths.init();
        final GDImageSizeGenerator gdImageSizeGenerator = new GDImageSizeGenerator();
        
        gdImageSizeGenerator.process();
    }
    
}
