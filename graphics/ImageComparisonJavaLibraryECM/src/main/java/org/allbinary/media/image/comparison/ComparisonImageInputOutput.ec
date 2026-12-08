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
import "ImageIOInterface"
import "LogUtil"
import "CommonStrings"
import "ImageComparisonResultCacheSingleton"
import "AutomaticCacheInterface"
import "ImageComparisonResultFrameCacheable"
import "ImageComparisonResult"
import "StringMaker"
import "ImageOutputData"
import "LongUtil"
import "MediaDataFactory"
import "ChangedPixelsUtil"
import "BufferedImageCacheable"
import "BufferedImage"
import "ImagePersistanceUtil"

public class ComparisonImageInputOutput : JObject
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageIOInterface") || JObject::jimplements(jname);
   }

   void jfields_ComparisonImageInputOutput()
   {
    this.logUtil = LogUtil_getInstance();
   }
   ComparisonImageInputOutput jinit_ComparisonImageInputOutput_0()
   {
      jinit_JObject_0();
      jfields_ComparisonImageInputOutput();
      {
      }
      return this;
   }
   virtual void save(Long frame)
   {
        CommonStrings commonStrings;
        commonStrings = CommonStrings_getInstance();
        if (frame > 0) {
            ImageComparisonResultFrameCacheable imageComparisonResultFrameCacheable;
            imageComparisonResultFrameCacheable = ((ImageComparisonResultFrameCacheable)(((JObject)((void * (*)(void *, void *))JR_method((((JObject)(ImageComparisonResultCacheSingleton_getInstance()))), "get_"))((((JObject)(ImageComparisonResultCacheSingleton_getInstance()))), frame))));
            if (imageComparisonResultFrameCacheable != null) {
                ImageComparisonResult imageComparisonResult;
                imageComparisonResult = imageComparisonResultFrameCacheable.getImageComparisonResult();
                this.save_2(imageComparisonResult, imageComparisonResultFrameCacheable.getFrame());
            } else {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Comparison Results Not Available for Output: ")), JR_ofObject(frame)), this, commonStrings.SAVE);
            }
        } else {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("No Comparison Results: for first frame: ")), JR_ofObject(frame)), this, commonStrings.SAVE);
        }
   }
   virtual void save_2(ImageComparisonResult imageComparisonResult, Long frame)
   {
      MediaDataFactory jtemp1;
      MediaDataFactory jtemp2;
      BufferedImageCacheable jtemp3;
      BufferedImageCacheable jtemp4;
        CommonStrings commonStrings;
        StringMaker filePathStringBuffer;
        StringMaker filePathStringBuffer1;
        JString filePath1;
        StringMaker filePathStringBuffer2;
        JString filePath2;
        BufferedImageCacheable * bufferedImageCacheables;
        BufferedImage * bufferedImageArray;
        ImagePersistanceUtil imagePersistanceUtil;
        commonStrings = CommonStrings_getInstance();
        filePathStringBuffer = (StringMaker { }).jinit_StringMaker_0();
        filePathStringBuffer.append((ImageOutputData_jclinit(), ImageOutputData_SAVE_PATH));
        filePathStringBuffer.append(LongUtil_fillIn(frame.toString()));
        filePathStringBuffer.append((ComparisonImageInputOutput_jclinit(), ComparisonImageInputOutput_ROOT_NAME));
        filePathStringBuffer1 = (StringMaker { }).jinit_StringMaker_0();
        filePathStringBuffer1.append(filePathStringBuffer.toString());
        filePathStringBuffer1.append(JR_lit("_1"));
        jtemp1 = MediaDataFactory_getInstance();
        filePathStringBuffer1.append(jtemp1.JPG.getExtension());
        filePath1 = filePathStringBuffer1.toString();
        filePathStringBuffer2 = (StringMaker { }).jinit_StringMaker_0();
        filePathStringBuffer2.append(filePathStringBuffer.toString());
        filePathStringBuffer2.append(JR_lit("_2"));
        jtemp2 = MediaDataFactory_getInstance();
        filePathStringBuffer2.append(jtemp2.JPG.getExtension());
        filePath2 = filePathStringBuffer2.toString();
        bufferedImageCacheables = ChangedPixelsUtil_generateBufferedImageChacheables(imageComparisonResult);
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Comparison Image File Path 1: ")), JR_ofString(filePath1)), this, commonStrings.SAVE);
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Comparison Image File Path 2: ")), JR_ofString(filePath2)), this, commonStrings.SAVE);
        bufferedImageArray = ((BufferedImage *) JR_newArray(sizeof(BufferedImage), 2));
        jtemp3 = bufferedImageCacheables[0];
        bufferedImageArray[0] = jtemp3.getBufferedImage();
        jtemp4 = bufferedImageCacheables[1];
        bufferedImageArray[1] = jtemp4.getBufferedImage();
        imagePersistanceUtil = ImagePersistanceUtil_getInstance();
        imagePersistanceUtil.saveWithImageIO_2_StringBufferedImage(filePath1, bufferedImageArray[0]);
        imagePersistanceUtil.saveWithImageIO_2_StringBufferedImage(filePath2, bufferedImageArray[1]);
   }
};

JString ComparisonImageInputOutput_ROOT_NAME;

void ComparisonImageInputOutput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ComparisonImageInputOutput_ROOT_NAME = JR_lit("_Changed_");
}


