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
import "TimeDelayHelper"
import "Image"
import "PlaynImage"
import "GameFeatureImageCacheFactory"
import "Hashtable"
import "HashtableUtil"
import "PreLogUtil"

public class ImageCompleteUtil : JObject
{
public:
   TimeDelayHelper timeDelayHelper;
   TimeDelayHelper allTimeDelayHelper;

   void jfields_ImageCompleteUtil()
   {
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(18000);
    this.allTimeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(120000);
   }

   ImageCompleteUtil jinit_ImageCompleteUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageCompleteUtil();
      return this;
   }
   virtual void waitForImage(Image image, JString name)
   {
        this.timeDelayHelper.setStartTime();
        this.waitForATime(image, name, this.timeDelayHelper);
   }
   virtual bool isReady(Image image, JString name, TimeDelayHelper timeDelayHelper)
   {
        PlaynImage playnImage;
        playnImage = ((PlaynImage)(image));
        
        
        
        if (!playnImage.getImage().isReady() && playnImage.getImage().width() + playnImage.getImage().height() == 0) {
            if (timeDelayHelper.isTime()) {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ")), JR_ofString(name))));
            }
            return false;
        }
        return true;
   }
   void waitForATime(Image image, JString name, TimeDelayHelper timeDelayHelper)
   {
        PlaynImage playnImage;
        playnImage = ((PlaynImage)(image));
        
        
        
        while (!playnImage.getImage().isReady() && playnImage.getImage().width() + playnImage.getImage().height() == 0) {
            if (timeDelayHelper.isTime()) {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: ")), JR_ofString(name))));
            }
        }
   }
   virtual void waitForAll()
   {
      ImageCache jtemp7;
      HashtableUtil jtemp8;
        Hashtable hashtable;
        JObject * objectArray;
        int size;
        this.allTimeDelayHelper.setStartTime();
        jtemp7 = GameFeatureImageCacheFactory_getInstance();
        hashtable = jtemp7.getHashtable();
        jtemp8 = HashtableUtil_getInstance();
        objectArray = jtemp8.getKeysAsArray(hashtable);
        size = JR_len(objectArray);
        PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Total: ")), JR_ofInt(size)), this, JR_lit("waitForAll"));
        { int index; for (index = 0; index < size; index++) {
            this.waitForATime(((Image)(hashtable.get_(objectArray[index]))), ((JString)(objectArray[index])), this.allTimeDelayHelper);
        } }
   }
};

ImageCompleteUtil ImageCompleteUtil_instance;

void ImageCompleteUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageCompleteUtil_instance = (ImageCompleteUtil { }).jinit_ImageCompleteUtil_0();
}

ImageCompleteUtil ImageCompleteUtil_getInstance()
{
        return (ImageCompleteUtil_jclinit(), ImageCompleteUtil_instance);
}


