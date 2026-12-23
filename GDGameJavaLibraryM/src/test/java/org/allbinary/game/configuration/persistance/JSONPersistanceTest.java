package org.allbinary.game.configuration.persistance;

import junit.framework.TestCase;

public final class JSONPersistanceTest extends TestCase {
    public void testRecordNames() {
        final String boundary = "12345678901234567890123456789012";
        assertEquals("score", JSONPersistance.recordName("score"));
        assertEquals(boundary, JSONPersistance.recordName(boundary));
        final String first = JSONPersistance.recordName(boundary + "first");
        assertEquals(32, first.length());
        assertEquals(first, JSONPersistance.recordName(boundary + "first"));
        assertFalse(first.equals(JSONPersistance.recordName(boundary + "second")));
    }
}
