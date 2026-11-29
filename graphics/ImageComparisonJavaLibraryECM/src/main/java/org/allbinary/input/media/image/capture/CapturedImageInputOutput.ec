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
// package org.allbinary.input.media.image.capture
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
import "CapturedBufferedImagesCacheSingleton"
import "AutomaticCacheInterface"
import "BufferedImageFrameCacheable"
import "ImageUtil"
import "StringMaker"
import "ImageOutputData"
import "LongUtil"
import "MediaDataFactory"
import "ImagePersistanceUtil"
import "BufferedImage"

public class CapturedImageInputOutput : JObject
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageIOInterface") || JObject::jimplements(jname);
   }

   void jfields_CapturedImageInputOutput()
   {
    this.logUtil = LogUtil_getInstance();
   }

   CapturedImageInputOutput jinit_CapturedImageInputOutput_0()
   {
      jinit_JObject_0();
      jfields_CapturedImageInputOutput();
      return this;
   }
   virtual void save(Long frame)
   {
        CommonStrings commonStrings;
        BufferedImageFrameCacheable capturedBufferedImageCacheable;
        commonStrings = CommonStrings_getInstance();
        capturedBufferedImageCacheable = (((BufferedImageFrameCacheable)(((JObject)((void * (*)(void *, void *))JR_method((((JObject)(CapturedBufferedImagesCacheSingleton_getInstance()))), "get_"))((((JObject)(CapturedBufferedImagesCacheSingleton_getInstance()))), frame)))));
        this.logUtil.putF((JR_concat(JR_ofString(JR_lit("Saving: ")), JR_ofString(capturedBufferedImageCacheable.toString()))), this, commonStrings.SAVE);
        this.save_2(capturedBufferedImageCacheable.getBufferedImage(), frame);
   }
   virtual void save_2(BufferedImage bufferedImage, Long frame)
   {
      MediaDataFactory jtemp1;
        CommonStrings commonStrings;
        ImageUtil imageUtil;
        StringMaker filePathStringBuffer;
        JString filePath;
        ImagePersistanceUtil imagePersistanceUtil;
        commonStrings = CommonStrings_getInstance();
        imageUtil = ImageUtil_getInstance();
        filePathStringBuffer = (StringMaker { }).jinit_StringMaker_0();
        filePathStringBuffer.append((ImageOutputData_jclinit(), ImageOutputData_SAVE_PATH));
        filePathStringBuffer.append(LongUtil_fillIn(frame.toString()));
        jtemp1 = MediaDataFactory_getInstance();
        filePathStringBuffer.append(jtemp1.JPG.getExtension());
        filePath = filePathStringBuffer.toString();
        this.logUtil.putF((JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Image File Path: ")), JR_ofString(filePath))), JR_ofString(imageUtil.toString1(bufferedImage)))), this, commonStrings.SAVE);
        imagePersistanceUtil = ImagePersistanceUtil_getInstance();
        imagePersistanceUtil.saveWithImageIO_2_StringBufferedImage(filePath, bufferedImage);
   }
};


void CapturedImageInputOutput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


