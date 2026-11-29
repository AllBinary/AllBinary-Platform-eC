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
import "LogUtil"
import "CommonStrings"
import "BufferedImage"
import "BasicArrayList"
import "BasicArrayListD"
import "ImageUtil"
import "PixelDelta"
import "StringMaker"

public class ImageComparisonResult : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BufferedImage * bufferedImages;
   JString name;
   bool isSameHeight;
   bool isSameWidth;
   int imageHeight;
   int imageWidth;
   BasicArrayList nonMatchingPixelVector;
   Long frameOne;
   Long frameTwo;
   int pixelsThatMatch;
   int pixelsIgnored;
   int tolerance;
   float matchingPercent;

   void jfields_ImageComparisonResult()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.bufferedImages = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), 2));
    this.matchingPercent = ((float) (-1));
   }
   ImageComparisonResult jinit_ImageComparisonResult_6(JString name, BufferedImage bufferedImage, BufferedImage bufferedImage2, Long frameOne, Long frameTwo, int tolerance)
   {
      jinit_JObject_0();
      jfields_ImageComparisonResult();
      {
        int imageHeight;
        int imageWidth;
        this.name = name;
        this.nonMatchingPixelVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        this.bufferedImages[0] = bufferedImage;
        this.bufferedImages[1] = bufferedImage2;
        this.frameOne = frameOne;
        this.frameTwo = frameTwo;
        this.setTolerance(0);
        imageHeight = bufferedImage.getHeight();
        imageWidth = bufferedImage.getWidth();
        if (bufferedImage.getHeight() != bufferedImage2.getHeight()) {
            this.isSameHeight = false;
            if (imageHeight > bufferedImage2.getHeight()) {
                imageHeight = bufferedImage2.getHeight();
            }
        } else {
            this.isSameHeight = true;
        }
        if (bufferedImage.getWidth() != bufferedImage2.getWidth()) {
            this.isSameWidth = false;
            if (imageWidth > bufferedImage2.getWidth()) {
                imageWidth = bufferedImage2.getWidth();
            }
        } else {
            this.isSameWidth = true;
        }
        this.imageWidth = imageWidth;
        this.imageHeight = imageHeight;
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
   virtual float getMatchingPercent()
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
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      BasicArrayList jtemp12;
        jtemp11 = (StringMaker { }).jinit_StringMaker_0();
        jtemp10 = jtemp11.append(JR_lit("ImageComparisonInfo: "));
        jtemp9 = jtemp10.append(this.name);
        jtemp8 = jtemp9.append(JR_lit(" Number Of Matching Pixels: "));
        jtemp12 = this.getNonMatchingPixelVector();
        jtemp7 = jtemp8.appendint(this.pixelsThatMatch);
        jtemp6 = jtemp7.append(JR_lit("\nNumber Of Non-Matching Pixels: "));
        jtemp5 = jtemp6.appendint(jtemp12.size());
        jtemp4 = jtemp5.append(JR_lit("\nNumber Of Pixels Ignored: "));
        jtemp3 = jtemp4.appendint(this.pixelsIgnored);
        jtemp2 = jtemp3.append(JR_lit("\nMatching Percentage: "));
        jtemp1 = jtemp2.appendfloat(this.getMatchingPercent());
        return jtemp1.toString();
   }
   virtual BufferedImage * getBufferedImages()
   {
        return this.bufferedImages;
   }
   virtual int getTolerance()
   {
        return this.tolerance;
   }
   void setTolerance(int tolerance)
   {
        this.tolerance = tolerance;
   }
   virtual Long getFrameOne()
   {
        return this.frameOne;
   }
   virtual Long getFrameTwo()
   {
        return this.frameTwo;
   }
};


void ImageComparisonResult_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


