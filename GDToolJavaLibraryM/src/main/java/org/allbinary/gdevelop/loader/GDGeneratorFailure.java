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
 * What a generator thread does when it fails. A command line run ends. A process that stays, like the preview, keeps
 * the exception and goes on.
 */
public class GDGeneratorFailure {

    private static final GDGeneratorFailure instance = new GDGeneratorFailure();

    /**
     * @return the instance
     */
    public static GDGeneratorFailure getInstance() {
        return GDGeneratorFailure.instance;
    }

    private volatile boolean isExiting = true;
    private volatile Exception exception = null;

    /** The process stays when a generator fails. Also forgets the last failure */
    public void keepProcess() {
        this.isExiting = false;
        this.exception = null;
    }

    public void process(final Exception e) {
        this.set(e);
        if (this.isExiting) {
            System.exit(1);
        }
    }

    public void set(final Exception e) {
        this.exception = e;
    }

    /** The last failure or null */
    public Exception get() {
        return this.exception;
    }
}
