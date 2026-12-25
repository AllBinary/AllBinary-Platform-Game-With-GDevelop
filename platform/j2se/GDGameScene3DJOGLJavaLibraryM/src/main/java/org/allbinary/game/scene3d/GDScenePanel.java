package org.allbinary.game.scene3d;

import java.awt.Color;
import java.awt.Font;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import javax.imageio.ImageIO;

/** Rasterize a nine-slice panel and its centered label once for each input state. */
final class GDScenePanel {
    static BufferedImage render(final String source,final int width,final int height,final int[] margins,
            final String text,final int size,final String color,final int offset) throws Exception {
        final BufferedImage image=ImageIO.read(new ByteArrayInputStream(GDGlbMesh.bytes(source)));
        final BufferedImage result=new BufferedImage(width,height,BufferedImage.TYPE_INT_ARGB);
        final Graphics2D graphics=result.createGraphics();
        try {
            final int[] sx={0,margins[0],image.getWidth()-margins[2],image.getWidth()};
            final int[] sy={0,margins[1],image.getHeight()-margins[3],image.getHeight()};
            final int[] dx={0,margins[0],width-margins[2],width};
            final int[] dy={0,margins[1],height-margins[3],height};
            for (int j=0;j<3;j++) {
                for (int i=0;i<3;i++) {
                    graphics.drawImage(image,dx[i],dy[j],dx[i+1],dy[j+1],sx[i],sy[j],sx[i+1],sy[j+1],(imageSource,flags,x,y,w,h) -> false);
                }
            }
            final float[] rgb=GDLighting3D.color(color);
            graphics.setColor(new Color(rgb[0],rgb[1],rgb[2]));
            graphics.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING,RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
            graphics.setFont(new Font(Font.SANS_SERIF,Font.PLAIN,size));
            final int available=width-margins[0]-margins[2];
            final int actual=graphics.getFontMetrics().stringWidth(text);
            if (actual>available && available>0) { graphics.setFont(graphics.getFont().deriveFont(size*available/(float)actual)); }
            graphics.drawString(text,(width-graphics.getFontMetrics().stringWidth(text))/2,
                    (height+graphics.getFontMetrics().getAscent()-graphics.getFontMetrics().getDescent()+margins[1]-margins[3])/2+offset);
        } finally { graphics.dispose(); }
        return result;
    }
}
