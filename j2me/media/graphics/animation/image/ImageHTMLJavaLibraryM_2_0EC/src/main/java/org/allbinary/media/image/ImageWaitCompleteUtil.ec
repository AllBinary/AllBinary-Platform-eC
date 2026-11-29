/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "ImageCompleteUtil"
import "LogUtil"
import "TimeDelayHelper"
import "Image"
import "PlaynImage"
import "CoreImage"
import "GameFeatureImageCacheFactory"
import "ABHashtable"
import "HashtableUtil"
import "PreLogUtil"

public class ImageWaitCompleteUtil : ImageCompleteUtil
{
public:
   LogUtil logUtil;
   TimeDelayHelper timeDelayHelper;
   TimeDelayHelper allTimeDelayHelper;

   void jfields_ImageWaitCompleteUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(18000);
    this.allTimeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(120000);
   }
   ImageWaitCompleteUtil jinit_ImageWaitCompleteUtil_0()
   {
      jinit_ImageCompleteUtil_0();
      jfields_ImageWaitCompleteUtil();
      {
      }
      return this;
   }
   virtual void waitForImage(Image image, JString name)
   {
        this.timeDelayHelper.setStartTimeTNT();
        this.waitForATime(image, name, this.timeDelayHelper);
   }
   virtual void handleTimeout(JString name)
   {
        if (this.timeDelayHelper.isTimeTNT()) {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ")), JR_ofString(name))));
        }
   }
   void waitForATime(Image image, JString name, TimeDelayHelper timeDelayHelper)
   {
        PlaynImage playnImage;
        CoreImage playnCoreImage;
        playnImage = ((PlaynImage)(image));
        playnCoreImage = ((CoreImage)(playnImage.getImage()));
        while (!playnCoreImage.isReady() || playnCoreImage.width() + playnCoreImage.height() <= 0) {
            if (timeDelayHelper.isTimeTNT()) {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ")), JR_ofString(name))));
            }
        }
        if (!image.isReady()) {
            image.init_1_Object(image.getImage());
        }
   }
   virtual void waitForAll()
   {
      ImageCache jtemp1;
      HashtableUtil jtemp2;
        ABHashtable hashtable;
        JObject * objectArray;
        int size;
        this.allTimeDelayHelper.setStartTimeTNT();
        jtemp1 = GameFeatureImageCacheFactory_getInstance();
        hashtable = jtemp1.getHashtableP();
        jtemp2 = HashtableUtil_getInstance();
        objectArray = jtemp2.getKeysAsArray(hashtable);
        size = JR_len(objectArray);
        PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Image Total: ")), JR_ofInt(size)), this, JR_lit("waitForAll"));
        { int index; for (index = 0; index < size; index++) {
            this.waitForATime(((Image)(hashtable.get_(objectArray[index]))), ((JString)(objectArray[index])), this.allTimeDelayHelper);
        } }
   }
};


void ImageWaitCompleteUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


