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
import "ImageUtil"
import "ImageJ2SEUtil"
import "BufferedImage"
import "Image"
import "Graphics2D"

public class ImageJ2SERotationUtil : JObject
{
public:
   ImageUtil imageUtil;
   ImageJ2SEUtil imageJ2SEUtil;
   double TWO_PIE;

   void jfields_ImageJ2SERotationUtil()
   {
    this.imageUtil = ImageUtil_getInstance();
    this.imageJ2SEUtil = ImageJ2SEUtil_getInstance();
    this.TWO_PIE = 2.0 * (Math_jclinit(), Math_PI);
   }
   ImageJ2SERotationUtil jinit_ImageJ2SERotationUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageJ2SERotationUtil();
      {
      }
      return this;
   }
   virtual BufferedImage getRotatedImage(Image bufferedImage, int totalAngle)
   {
        return this.getRotatedImageRadians(bufferedImage, this.TWO_PIE * ((double) totalAngle) / 360.0);
   }
   virtual BufferedImage getRotatedImageRadians(Image bufferedImage, double radians)
   {
        BufferedImage newBufferedImage;
        newBufferedImage = this.imageUtil.create(bufferedImage.getWidth(null), bufferedImage.getHeight(null));
        return this.drawRotatedImageRadians(bufferedImage, newBufferedImage, newBufferedImage.createGraphics(), radians);
   }
   BufferedImage drawRotatedImageRadians(Image bufferedImage, BufferedImage newBufferedImage, Graphics2D g, double radians)
   {
        g.rotate(radians, newBufferedImage.getWidth(null) / 2, newBufferedImage.getHeight(null) / 2);
        g.drawImage(bufferedImage, 0, 0, bufferedImage.getWidth(null), bufferedImage.getHeight(null), null);
        g.dispose();
        return newBufferedImage;
   }
   virtual BufferedImage rotateImage(Image bufferedImage, BufferedImage newBufferedImage, int totalAngle)
   {
        Graphics2D g;
        g = newBufferedImage.createGraphics();
        g.setBackground(this.imageJ2SEUtil.TRANSPARENT_COLOR);
        g.clearRect(0, 0, newBufferedImage.getWidth(), newBufferedImage.getHeight());
        return this.drawRotatedImageRadians(bufferedImage, newBufferedImage, g, this.TWO_PIE * ((double) totalAngle) / 360.0);
   }
   virtual BufferedImage createRotatedImage(Image bufferedImage, BufferedImage newBufferedImage, int totalAngle)
   {
        Graphics2D g;
        g = newBufferedImage.createGraphics();
        return this.drawRotatedImageRadians(bufferedImage, newBufferedImage, g, this.TWO_PIE * ((double) totalAngle) / 360.0);
   }
   virtual BufferedImage * getRotatedImages(Image bufferedImage, int numberOfFrames, int totalAngle)
   {
        BufferedImage * bufferedImageArray;
        double arc;
        int size;
        bufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), numberOfFrames));
        arc = (this.TWO_PIE) * ((double) totalAngle) / 360.0;
        size = JR_len(bufferedImageArray);
        { int index; for (index = 0; index < size; index++) {
            double radians;
            radians = (arc / ((double) size)) * ((double) index);
            bufferedImageArray[index] = this.getRotatedImageRadians(bufferedImage, radians);
        } }
        return bufferedImageArray;
   }
   virtual BufferedImage createSpriteImage(BufferedImage * bufferedImageArray)
   {
        int columns;
        int rows;
        int size;
        BufferedImage firstBufferedImage;
        BufferedImage bufferedImage;
        Graphics2D g;
        int columnIndex;
        int rowIndex;
        BufferedImage nextBufferedImage;
        columns = 9;
        rows = 0;
        size = JR_len(bufferedImageArray);
        if (size < columns) {
            columns = size;
        }
        rows = (size / columns);
        if (size % columns != 0) {
            rows++;
        }
        firstBufferedImage = bufferedImageArray[0];
        bufferedImage = this.imageUtil.create(firstBufferedImage.getWidth(null) * columns, firstBufferedImage.getHeight(null) * rows);
        g = bufferedImage.createGraphics();
        columnIndex = 0;
        rowIndex = 0;
        nextBufferedImage = null;
        { int index; for (index = 0; index < size; index++) {
            if (index / 9 != 0 && index % 9 == 0) {
                rowIndex++;
                columnIndex = 0;
            }
            nextBufferedImage = bufferedImageArray[index];
            g.drawImage(nextBufferedImage, nextBufferedImage.getWidth(null) * columnIndex, nextBufferedImage.getHeight(null) * rowIndex, nextBufferedImage.getWidth(null), nextBufferedImage.getHeight(null), null);
            columnIndex++;
        } }
        g.dispose();
        return bufferedImage;
   }
};

ImageJ2SERotationUtil ImageJ2SERotationUtil_instance;

void ImageJ2SERotationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageJ2SERotationUtil_instance = (ImageJ2SERotationUtil { }).jinit_ImageJ2SERotationUtil_0();
}

ImageJ2SERotationUtil ImageJ2SERotationUtil_getInstance()
{
        return (ImageJ2SERotationUtil_jclinit(), ImageJ2SERotationUtil_instance);
}


