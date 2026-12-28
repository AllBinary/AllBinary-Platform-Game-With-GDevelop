/*
* AllBinary Open License Version 1
* Copyright (c) 2011 AllBinary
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
package org.allbinary.game.googleplay;

import android.app.Application;
import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;

/**
 * Has no content. Android creates it before the activity of the game
 */
public class GDGameGooglePlayProvider extends ContentProvider
{
    @Override
    public boolean onCreate()
    {
        GDGameGooglePlayService.start((Application) this.getContext().getApplicationContext());
        return true;
    }

    @Override
    public Cursor query(final Uri uri, final String[] projection, final String selection, final String[] selectionArgs, final String sortOrder)
    {
        return null;
    }

    @Override
    public String getType(final Uri uri)
    {
        return null;
    }

    @Override
    public Uri insert(final Uri uri, final ContentValues values)
    {
        return null;
    }

    @Override
    public int delete(final Uri uri, final String selection, final String[] selectionArgs)
    {
        return 0;
    }

    @Override
    public int update(final Uri uri, final ContentValues values, final String selection, final String[] selectionArgs)
    {
        return 0;
    }
}
