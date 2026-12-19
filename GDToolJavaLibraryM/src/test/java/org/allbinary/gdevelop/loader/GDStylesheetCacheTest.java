package org.allbinary.gdevelop.loader;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.CyclicBarrier;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import junit.framework.TestCase;

public class GDStylesheetCacheTest extends TestCase {
    public void testConcurrentStylesheetReadsStayPairedWithPaths() throws Exception {
        final Path root = Files.createTempDirectory("gd-style-cache");
        GDPaths.initGenPath(root.toString() + java.io.File.separator, GDLanguageFactory.getInstance().HASKELL);
        final GDData data = GDData.getInstance();
        final int workers = 8;
        final int count = 64;
        final String[] paths = new String[count];
        for (int i = 0; i < count; i++) {
            Path file = root.resolve("style-" + i + ".xsl");
            paths[i] = file.toString();
            Files.write(file, ("style-" + i).getBytes(StandardCharsets.UTF_8));
        }
        final CyclicBarrier start = new CyclicBarrier(workers);
        final ExecutorService pool = Executors.newFixedThreadPool(workers);
        final List<Future<Void>> results = new ArrayList<Future<Void>>();
        try {
            for (int w = 0; w < workers; w++) {
                final int offset = w;
                results.add(pool.submit(new Callable<Void>() {
                    public Void call() throws Exception {
                        final SharedBytes buffer = new SharedBytes();
                        start.await(30, java.util.concurrent.TimeUnit.SECONDS);
                        for (int i = 0; i < 3 * count; i++) {
                            int key = (i + offset * (count / workers)) % count;
                            assertEquals("style-" + key, data.getAsString(paths[key], buffer));
                        }
                        return null;
                    }
                }));
            }
            for (Future<Void> result : results) result.get();
        } finally {
            pool.shutdownNow();
        }
    }
}