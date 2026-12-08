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
// package org.allbinary.media.image.comparison
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageComparatorConstraintsInterface"
import "ColorCacheFactory"
import "AutomaticCacheInterface"
import "ColorCacheable"
import "Color"
import "PixelDeltaFactory"
import "ImageComparisonResult"
import "GPoint"
import "StringUtil"
import "BufferedImage"
import "PointFactory"

public class ImageComparator : JObject
{
public:
   JObject imageComparatorConstraintsInterface;
   ImageComparator jinit_ImageComparator_1(JObject imageComparatorConstraintsInterface)
   {
      jinit_JObject_0();
      {
        this.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface;
      }
      return this;
   }
   void process(ImageComparisonResult imageComparisonInfo, GPoint point)
   {
      BufferedImage jtemp1;
      BufferedImage jtemp2;
        bool isCollsionWithAvoidRectangles;
        isCollsionWithAvoidRectangles = ((bool (*)(void *, void *))JR_method(this.imageComparatorConstraintsInterface, "isCollisionWithAvoidRectangles_1_GPoint"))(this.imageComparatorConstraintsInterface, point);
        if (!isCollsionWithAvoidRectangles) {
            int rgb1;
            int rgb2;
            JObject automaticCacheInterface;
            Integer colorInteger;
            ColorCacheable colorCacheable;
            Color color;
            Integer colorInteger2;
            ColorCacheable colorCacheable2;
            Color color2;
            jtemp1 = imageComparisonInfo.getBufferedImages()[0];
            rgb1 = jtemp1.getRGB(point.getX(), point.getY());
            jtemp2 = imageComparisonInfo.getBufferedImages()[1];
            rgb2 = jtemp2.getRGB(point.getX(), point.getY());
            automaticCacheInterface = ColorCacheFactory_getInstance();
            colorInteger = Integer_valueOf(rgb1);
            colorCacheable = ((ColorCacheable)(((JObject)((void * (*)(void *, void *))JR_method(automaticCacheInterface, "get_"))(automaticCacheInterface, colorInteger))));
            color = colorCacheable.getColor();
            colorInteger2 = Integer_valueOf(rgb2);
            colorCacheable2 = ((ColorCacheable)(((JObject)((void * (*)(void *, void *))JR_method(automaticCacheInterface, "get_"))(automaticCacheInterface, colorInteger))));
            color2 = colorCacheable.getColor();
            if (((bool (*)(void *, int, void *, void *))JR_method(this.imageComparatorConstraintsInterface, "isColorAllowed"))(this.imageComparatorConstraintsInterface, 0, point, color) || ((bool (*)(void *, int, void *, void *))JR_method(this.imageComparatorConstraintsInterface, "isColorAllowed"))(this.imageComparatorConstraintsInterface, 1, point, color2)) {
                if (((rgb1 - rgb2) < 0 ? -(rgb1 - rgb2) : (rgb1 - rgb2)) <= imageComparisonInfo.getTolerance()) {
                    imageComparisonInfo.pixelsThatMatch++;
                } else {
                    imageComparisonInfo.add(PixelDeltaFactory_getInstance4(point.getX(), point.getY(), rgb1, rgb2));
                }
            }
        } else {
            imageComparisonInfo.pixelsIgnored++;
        }
   }
   virtual ImageComparisonResult compare_5(BufferedImage bufferedImage1, BufferedImage bufferedImage2, Long frameOne, Long frameTwo, int tolerance)
   {
      StringUtil jtemp3;
        jtemp3 = StringUtil_getInstance();
        return this.compare_6(bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance, jtemp3.EMPTY_STRING);
   }
   virtual ImageComparisonResult compare_6(BufferedImage bufferedImage1, BufferedImage bufferedImage2, Long frameOne, Long frameTwo, int tolerance, JString name)
   {
      PointFactory jtemp4;
      BasicArrayList jtemp5;
        ImageComparisonResult imageComparisonInfo;
        if (bufferedImage1 == null || bufferedImage2 == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Input images must not be null.")));
        }
        imageComparisonInfo = (ImageComparisonResult { }).jinit_ImageComparisonResult_6(name, bufferedImage1, bufferedImage2, frameOne, frameTwo, tolerance);
        { int indexY; for (indexY = 0; indexY < imageComparisonInfo.imageHeight; indexY++) {
            { int indexX; for (indexX = 0; indexX < imageComparisonInfo.imageWidth; indexX++) {
                jtemp4 = PointFactory_getInstance();
                this.process(imageComparisonInfo, jtemp4.createXY(indexX, indexY));
                jtemp5 = imageComparisonInfo.getNonMatchingPixelVector();
                if (jtemp5.size() > ((int (*)(void *))JR_method(this.imageComparatorConstraintsInterface, "getMaxNonMatchingPixelDeltas"))(this.imageComparatorConstraintsInterface)) {
                    break;
                }
            } }
        } }
        return imageComparisonInfo;
   }
};


void ImageComparator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


