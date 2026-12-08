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
// package org.allbinary.media.image.search
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "BasicArrayList"
import "BufferedImage"
import "BasicArrayListD"
import "ImageUtil"
import "PixelDelta"

public class ImageComparisonSearch : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   bool isSameHeight;
   bool isSameWidth;
   int pixelsThatMatch;
   int pixelsIgnored;
   int imageHeight;
   int imageWidth;
   int tolerance;
   BasicArrayList nonMatchingPixelVector;
   BufferedImage * bufferedImages;
   float matchingPercent;

   void jfields_ImageComparisonSearch()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.matchingPercent = ((float) (-1));
   }
   ImageComparisonSearch jinit_ImageComparisonSearch_3(BufferedImage bufferedImage, BufferedImage bufferedImage2, int tolerance)
   {
      jinit_JObject_0();
      jfields_ImageComparisonSearch();
      {
        this.nonMatchingPixelVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.setBufferedImages((void *)(((BufferedImage *) JR_newArray(sizeof(BufferedImage), 2))));
        this.getBufferedImages()[0] = bufferedImage;
        this.getBufferedImages()[1] = bufferedImage2;
        this.imageHeight = bufferedImage.getHeight();
        this.imageWidth = bufferedImage.getWidth();
        if (bufferedImage.getHeight() != bufferedImage2.getHeight()) {
            this.isSameHeight = false;
            if (this.imageHeight > bufferedImage2.getHeight()) {
                this.imageHeight = bufferedImage2.getHeight();
            }
        } else {
            this.isSameHeight = true;
        }
        if (bufferedImage.getWidth() != bufferedImage2.getWidth()) {
            this.isSameWidth = false;
            if (this.imageWidth > bufferedImage2.getWidth()) {
                this.imageWidth = bufferedImage2.getWidth();
            }
        } else {
            this.isSameWidth = true;
        }
        if (!this.isSameWidth || !this.isSameHeight) {
            ImageUtil imageUtil;
            imageUtil = ImageUtil_getInstance();
            this.logUtil.putF(JR_lit("Images were not the same size? Most likely a resolution change."), this, this.commonStrings.CONSTRUCTOR);
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("1: ")), JR_ofString(imageUtil.toString1(bufferedImage))), this, this.commonStrings.CONSTRUCTOR);
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("2: ")), JR_ofString(imageUtil.toString1(bufferedImage2))), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   float getMatchingPercent()
   {
        if (this.matchingPercent == ((float) (-1))) {
            this.matchingPercent = ((float) this.pixelsThatMatch) / ((float) (this.imageWidth * this.imageHeight));
        }
        return this.matchingPercent;
   }
   virtual void add(PixelDelta pixel)
   {
        this.nonMatchingPixelVector.add(pixel);
   }
   virtual BasicArrayList getNonMatchingPixelVector()
   {
        return this.nonMatchingPixelVector;
   }
   virtual JString toString()
   {
      BasicArrayList jtemp1;
        jtemp1 = this.getNonMatchingPixelVector();
        return JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("ImageComparisonInfo: ")), JR_ofString(JR_lit(" Number Of Matching Pixels: ")))), JR_ofInt(this.pixelsThatMatch))), JR_ofString(JR_lit("\nNumber Of Non-Matching Pixels: ")))), JR_ofInt(jtemp1.size()))), JR_ofString(JR_lit("\nNumber Of Pixels Ignored: ")))), JR_ofInt(this.pixelsIgnored))), JR_ofString(JR_lit("\nMatching Percentage: ")))), JR_ofFloat(this.getMatchingPercent()));
   }
   virtual BufferedImage * getBufferedImages()
   {
        return this.bufferedImages;
   }
   void setBufferedImages(BufferedImage * bufferedImages)
   {
        this.bufferedImages = bufferedImages;
   }
   virtual int getTolerance()
   {
        return this.tolerance;
   }
   virtual void setTolerance(int tolerance)
   {
        this.tolerance = tolerance;
   }
};


void ImageComparisonSearch_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


