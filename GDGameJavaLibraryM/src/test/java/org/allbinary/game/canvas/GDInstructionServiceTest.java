package org.allbinary.game.canvas;

import com.sun.net.httpserver.HttpServer;
import java.io.OutputStream;
import java.lang.reflect.Proxy;
import java.net.InetSocketAddress;
import java.nio.charset.StandardCharsets;
import javax.microedition.media.Player;
import junit.framework.TestCase;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.util.BasicArrayList;

public final class GDInstructionServiceTest extends TestCase {
    public static final class Scene extends GDSceneGlobals {
        public String response = "";
        public String error = "";
    }

    public void testChannelFromExtensionIsEvaluatedOnce() throws Exception {
        final Scene scene = new Scene();
        final GDGlobals globals = new GDGlobals();
        scene.activate();
        try {
            final GDExtensionExpression expression = new GDExtensionExpression(-1,globals,this,new String[]{"","AudioName"}) {
                @Override
                protected void evaluate(final Frame frame) throws Exception {
                    frame.assign("Audio.ID","+","1");
                    frame.setResult("this.gdUtil.Variable(Audio.ID)");
                    frame.assign("Audio.Keys[this.gdUtil.GetArgumentAsString(\"AudioName\")]","=","this.gdUtil.Variable(Audio.ID)");
                }
            };
            final BasicArrayList[] channels = new BasicArrayList[16];
            for (int i = 1; i <= 18; i++) {
                assertEquals(i,globals.channelIndex(expression,"Track" + i));
            }
            assertEquals(18.0,((Number)scene.instructions.variables.get(scene,"Audio.Keys.Track18")).doubleValue(),0);
            assertSame(globals.channelList(channels,18),globals.channelList(channels,18));
            assertNotSame(globals.channelList(channels,17),globals.channelList(channels,18));
        } finally {
            scene.deactivate();
        }
    }

    private static final class AudioProbe extends PlayerComposite {
        int starts;
        int stops;
        int state = Player.STARTED;
        int volume;

        AudioProbe() {
            super((Player) Proxy.newProxyInstance(Player.class.getClassLoader(), new Class<?>[] {Player.class},
                    (proxy, method, args) -> { throw new AssertionError(method.getName()); }), 0);
        }

        @Override
        public long getMediaTime() { return 0; }

        @Override
        public void start() {
            this.state = Player.STARTED;
            this.starts++;
        }

        @Override
        public int getState() { return this.state; }

        @Override
        public void stop() {
            this.state = Player.PREFETCHED;
            this.stops++;
        }

        @Override
        public void setVolume(final int left, final int right) {
            this.volume = left;
        }
    }

    private final Scene scene = new Scene();
    private final GDGlobals game = new GDGlobals();

    private GDInstruction node(final String type, final String... args) {
        return new GDInstruction(this.scene, this.game, new BasicArrayList[2], type, false, args);
    }

    public void testSoundVolumeConditionUsesLogicalChannel() throws Exception {
        final GDInstruction silent = this.node("SoundChannelVolume", "", "100", "=", "0");
        final GDInstruction above = this.node("SoundChannelVolume", "", "100", ">", "35");
        TestCase.assertTrue(silent.execute());
        this.game.trackSound(100, new AudioProbe(), 35);
        TestCase.assertFalse(silent.execute());
        TestCase.assertFalse(above.execute());
        this.game.soundChannels.get(100).volumeFraction = 0.5;
        TestCase.assertTrue(above.execute());
        TestCase.assertEquals(35.5, above.number("SoundChannelVolume(100)"), 0.001);
        TestCase.assertEquals(0.0, above.number("MusicChannelVolume(100)"), 0.001);
    }

    public void testChannelConditions() throws Exception {
        final GDInstruction playing = this.node("SoundPlaying", "", "1");
        final GDInstruction paused = this.node("SoundPaused", "", "1");
        final GDInstruction stopped = this.node("SoundStopped", "", "1");
        assertTrue(stopped.execute());
        assertFalse(playing.execute());
        assertFalse(paused.execute());
        final AudioProbe active = new AudioProbe();
        this.game.trackSound(1, active, 100);
        assertTrue(playing.execute());
        assertFalse(stopped.execute());
        this.node("PauseSoundCanal", "", "1").execute();
        assertTrue(paused.execute());
        assertFalse(stopped.execute());
        assertFalse(playing.execute());
        this.node("RePlaySoundCanal", "", "1").execute();
        assertTrue(playing.execute());
        assertFalse(paused.execute());
        active.stop();
        assertTrue(stopped.execute());
        assertFalse(playing.execute());
    }

    public void testStopSoundChannelOnlyStopsCurrentSound() throws Exception {
        final AudioProbe replaced = new AudioProbe();
        final AudioProbe current = new AudioProbe();
        final AudioProbe other = new AudioProbe();
        final AudioProbe music = new AudioProbe();
        this.game.trackSound(1, replaced, 100);
        this.game.trackSound(1, current, 100);
        this.game.trackSound(2, other, 100);
        this.game.trackMusic(1, music, 100);
        final GDInstruction stop = this.node("StopSoundChannel", "", "1");
        assertTrue(stop.execute());
        assertTrue(this.node("SoundStopped", "", "1").execute());
        assertFalse(this.node("SoundPlaying", "", "1").execute());
        assertTrue(this.node("SoundPlaying", "", "2").execute());
        assertTrue(stop.execute());
        assertEquals(1, current.stops);
        assertEquals(0, replaced.stops);
        assertEquals(0, other.stops);
        assertEquals(0, music.stops);
    }

    public void testChannels() throws Exception {
        final AudioProbe old = new AudioProbe();
        final AudioProbe active = new AudioProbe();
        final AudioProbe music = new AudioProbe();
        this.game.trackSound(1, old, 50);
        this.game.trackSound(1, active, 100);
        this.game.trackMusic(1, music, 70);
        this.node("PauseSoundCanal", "", "1").execute();
        this.node("RePlaySoundCanal", "", "1").execute();
        this.node("RePlaySoundCanal", "", "1").execute();
        this.node("FadeMusicVolume", "", "1", "25", "0").execute();
        assertEquals(0, old.starts);
        assertEquals(0, old.stops);
        assertEquals(1, active.stops);
        assertEquals(1, active.starts);
        assertEquals(0, music.stops);
        assertEquals(25, music.volume);
        this.node("FadeMusicVolume", "", "1", "0", "2").execute();
        this.game.trackMusic(1, active, 100);
        this.scene.instructions.update(this.scene);
        assertEquals(0, active.volume);
    }

    public void testAsyncRequest() throws Exception {
        final HttpServer server = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
        server.createContext("/sample", exchange -> {
            final byte[] bytes = exchange.getRequestMethod().getBytes(StandardCharsets.UTF_8);
            exchange.sendResponseHeaders(200, bytes.length);
            try (final OutputStream output = exchange.getResponseBody()) {
                output.write(bytes);
            }
        });
        server.start();
        try {
            final String url = "\"http://127.0.0.1:" + server.getAddress().getPort() + "/sample\"";
            this.node("SendAsyncRequest", url, "\"body\"", "\"POST\"", "", "response", "error").execute();
            assertEquals("", this.scene.response);
            this.waitForCompletion();
            assertEquals("", this.scene.error);
            assertEquals("POST", this.scene.response);
            this.scene.response = "";
            this.node("SendAsyncRequest", "\"invalid\"", "", "", "", "response", "error").execute();
            this.waitForCompletion();
            assertFalse(this.scene.error.isEmpty());
        } finally {
            server.stop(0);
        }
    }

    private void waitForCompletion() throws Exception {
        final long end = System.nanoTime() + 5000000000L;
        while (this.scene.response.isEmpty() && this.scene.error.isEmpty() && System.nanoTime() < end) {
            Thread.sleep(10);
            this.scene.instructions.update(this.scene);
        }
    }
}
