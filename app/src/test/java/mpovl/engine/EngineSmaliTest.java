package mpovl.engine;

import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;

import com.android.tools.smali.smali.SmaliOptions;
import com.android.tools.smali.smali2.Smali;

import org.junit.Test;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;

public class EngineSmaliTest {

    @Test
    public void engineAssetsAssemble() throws Exception {
        File dir = new File("src/main/assets/overlay_engine/mpovl/engine");
        File[] files = dir.listFiles();
        assertTrue("engine assets missing", files != null && files.length >= 10);
        for (File file : files) {
            if (!file.getName().endsWith(".smali")) continue;
            SmaliOptions options = new SmaliOptions();
            options.apiLevel = 23;
            assertNotNull(file.getName(), Smali.assemble(read(file), options, 35));
        }
    }

    private static String read(File file) throws IOException {
        byte[] data = new byte[(int) file.length()];
        FileInputStream in = new FileInputStream(file);
        try {
            int offset = 0;
            while (offset < data.length) {
                int read = in.read(data, offset, data.length - offset);
                if (read < 0) break;
                offset += read;
            }
        } finally {
            in.close();
        }
        return new String(data, StandardCharsets.UTF_8);
    }
}
