/*
 *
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
// Generated Code Do Not Modify
// package org.allbinary.media.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"
import "CommonSeps"
import "GraphicsEnvironment"
import "GraphicsDevice"
import "GraphicsConfiguration"
import "Transparency"
import "BufferedImage"
import "AffineTransform"
import "Graphics2D"
import "J2SEImmutableImage"
import "J2SEMutableImage"
import "Image"
import "CommonLabels"
import "StringMaker"

public class ImageUtil : JObject
{
public:
   CommonStrings commonStrings;
   CommonSeps commonSeps;
   JString IIOIMAGE_POOL_NAME;
   JString CREATE_BUFFERED_IMAGE;

   void jfields_ImageUtil()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.commonSeps = CommonSeps_getInstance();
    this.IIOIMAGE_POOL_NAME = JR_lit("IIOIMAGE_POOL_NAME");
    this.CREATE_BUFFERED_IMAGE = JR_lit("createBufferedImage");
   }
   ImageUtil jinit_ImageUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageUtil();
      {
      }
      return this;
   }
   GraphicsConfiguration getDefaultConfiguration()
   {
        GraphicsEnvironment ge;
        GraphicsDevice gd;
        ge = GraphicsEnvironment_getLocalGraphicsEnvironment();
        gd = ge.getDefaultScreenDevice();
        return gd.getDefaultConfiguration();
   }
   virtual BufferedImage create(int width, int height)
   {
        GraphicsConfiguration graphicsConfiguration;
        graphicsConfiguration = this.getDefaultConfiguration();
        return graphicsConfiguration.createCompatibleImage(width, height, Transparency_TRANSLUCENT);
   }
   virtual BufferedImage * createBufferedImageForResize(BufferedImage * bufferedImageArray, int percent, bool scale)
   {
        int size;
        BufferedImage * scaledBufferedImageArray;
        BufferedImage bufferedImage;
        size = JR_len(bufferedImageArray);
        scaledBufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), size));
        bufferedImage = null;
        { int index; for (index = 0; index < size; index++) {
            int newWidth;
            int newHeight;
            bufferedImage = bufferedImageArray[index];
            newWidth = (bufferedImage.getWidth() * percent / 100);
            newHeight = (bufferedImage.getHeight() * percent / 100);
            scaledBufferedImageArray[index] = this.createBufferedImage(bufferedImage, newWidth, newHeight, scale);
        } }
        return scaledBufferedImageArray;
   }
   virtual BufferedImage * createBufferedImage2(BufferedImage * bufferedImageArray, float percent, bool scale)
   {
        int size;
        BufferedImage * scaledBufferedImageArray;
        BufferedImage bufferedImage;
        size = JR_len(bufferedImageArray);
        scaledBufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), size));
        bufferedImage = null;
        { int index; for (index = 0; index < size; index++) {
            int newWidth;
            int newHeight;
            bufferedImage = bufferedImageArray[index];
            newWidth = ((int) (((float) bufferedImage.getWidth()) * percent));
            newHeight = ((int) (((float) bufferedImage.getHeight()) * percent));
            scaledBufferedImageArray[index] = this.createBufferedImage(bufferedImage, newWidth, newHeight, scale);
        } }
        return scaledBufferedImageArray;
   }
   virtual BufferedImage * createBufferedImage3(BufferedImage * bufferedImageArray, int width, int height, bool scale)
   {
        int size;
        BufferedImage * scaledBufferedImageArray;
        size = JR_len(bufferedImageArray);
        scaledBufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), size));
        { int index; for (index = 0; index < size; index++) {
            scaledBufferedImageArray[index] = this.createBufferedImage(bufferedImageArray[index], width, height, scale);
        } }
        return scaledBufferedImageArray;
   }
   virtual BufferedImage createBufferedImageForSave(BufferedImage bufferedImage, int newWidth, int newHeight)
   {
        return this.createBufferedImage(bufferedImage, newWidth, newHeight, true);
   }
   virtual BufferedImage createBufferedImage(BufferedImage bufferedImage, int newWidth, int newHeight, bool scale)
   {
        return this.createBufferedImageAllowTranslate(bufferedImage, newWidth, newHeight, scale, false);
   }
   virtual BufferedImage createBufferedImageAllowTranslate(BufferedImage bufferedImage, int newWidth, int newHeight, bool scale, bool allowTranslate)
   {
        double width;
        double height;
        double d_newWidth;
        double d_newHeight;
        double widthRatio;
        double heightRatio;
        double ratioX;
        double ratioY;
        AffineTransform affineTransform;
        BufferedImage newBufferedImage;
        Graphics2D graphics;
        width = ((double) bufferedImage.getWidth());
        height = ((double) bufferedImage.getHeight());
        d_newWidth = ((double) newWidth);
        d_newHeight = ((double) newHeight);
        widthRatio = d_newWidth / width;
        heightRatio = d_newHeight / height;
        ratioX = 1.0;
        ratioY = 1.0;
        if (scale) {
            ratioX = widthRatio;
            ratioY = heightRatio;
        }
        affineTransform = AffineTransform_getScaleInstance(ratioX, ratioY);
        if (!scale && allowTranslate) {
            double dx;
            double dy;
            dx = (((double) newWidth) - width) / 2.0;
            dy = (((double) newHeight) - height) / 2.0;
            affineTransform.translate(dx, dy);
        }
        newBufferedImage = (BufferedImage { }).jinit_BufferedImage_3(newWidth, newHeight, BufferedImage_TYPE_INT_ARGB_PRE);
        graphics = newBufferedImage.createGraphics();
        graphics.drawRenderedImage(bufferedImage, affineTransform);
        return newBufferedImage;
   }
   virtual BufferedImage createBufferedImageWithLargerCanvas(BufferedImage bufferedImage, int newWidth, int newHeight)
   {
        double width;
        double height;
        double d_newWidth;
        double d_newHeight;
        double widthRatio;
        double heightRatio;
        int dx2;
        int dy2;
        int dx;
        int dy;
        int dx4;
        int dy4;
        BufferedImage newBufferedImage;
        Graphics2D graphics;
        width = ((double) bufferedImage.getWidth());
        height = ((double) bufferedImage.getHeight());
        d_newWidth = ((double) newWidth);
        d_newHeight = ((double) newHeight);
        widthRatio = d_newWidth / width;
        heightRatio = d_newHeight / height;
        dx2 = ((int) (((double) newWidth) - width));
        dy2 = ((int) (((double) newHeight) - height));
        dx = dx2 / 2;
        dy = dy2 / 2;
        dx4 = dx2 / 4;
        dy4 = dy2 / 4;
        newBufferedImage = (BufferedImage { }).jinit_BufferedImage_3(newWidth, newHeight, BufferedImage_TYPE_INT_ARGB_PRE);
        graphics = newBufferedImage.createGraphics();
        graphics.drawImage(bufferedImage, dx4, dy4, null);
        return newBufferedImage;
   }
   virtual BufferedImage convertToBufferedImage(Image toolkitImage)
   {
        BufferedImage bufferedImage;
        Graphics2D g2d;
        if (toolkitImage == null) {
            return null;
        }
        bufferedImage = (BufferedImage { }).jinit_BufferedImage_3(toolkitImage.getWidth(null), toolkitImage.getHeight(null), BufferedImage_TYPE_INT_ARGB);
        g2d = bufferedImage.createGraphics();
        g2d.drawImage(toolkitImage, 0, 0, null);
        g2d.dispose();
        return bufferedImage;
   }
   virtual BufferedImage getBufferedImage(Image image)
   {
        BufferedImage bufferedImage;
        bufferedImage = null;
        if (image.isMutable()) {
            J2SEMutableImage j2seImage;
            j2seImage = ((J2SEMutableImage)(image));
            bufferedImage = ((BufferedImage)(j2seImage.getImage()));
        } else {
            J2SEImmutableImage j2seImage;
            j2seImage = ((J2SEImmutableImage)(image));
            bufferedImage = ((BufferedImage)(j2seImage.getImage()));
        }
        return bufferedImage;
   }
   virtual JString toString1(BufferedImage bufferedImage)
   {
        CommonLabels commonLabels;
        StringMaker stringBuffer;
        commonLabels = CommonLabels_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit(" BufferedImage -"));
        stringBuffer.append(commonLabels.WIDTH_LABEL);
        stringBuffer.appendint(bufferedImage.getWidth());
        stringBuffer.append(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint(bufferedImage.getHeight());
        stringBuffer.append(JR_lit(" Type: "));
        stringBuffer.appendint(bufferedImage.getType());
        return stringBuffer.toString();
   }
};

ImageUtil ImageUtil_instance;

void ImageUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageUtil_instance = (ImageUtil { }).jinit_ImageUtil_0();
}

ImageUtil ImageUtil_getInstance()
{
        return (ImageUtil_jclinit(), ImageUtil_instance);
}


