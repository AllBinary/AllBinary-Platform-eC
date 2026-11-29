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
import "Image"
import "PlaynImage"
import "CoreImage"
import "PreLogUtil"
import "CommonStrings"
import "TimeDelayHelper"

public class ImageCompleteUtil : JObject
{
public:
   JString ISREADY;
   JString COMPLETE;

   void jfields_ImageCompleteUtil()
   {
    this.ISREADY = JR_lit("isReady");
    this.COMPLETE = JR_lit("Image loading complete for: ");
   }

   ImageCompleteUtil jinit_ImageCompleteUtil_0()
   {
      jinit_JObject_0();
      jfields_ImageCompleteUtil();
      return this;
   }
   virtual void waitForImage(Image image, JString name)
   {
   }
   virtual bool isReady(Image image, JString name, TimeDelayHelper timeDelayHelper)
   {
        PlaynImage playnImage;
        CoreImage playnCoreImage;
        CommonStrings commonStrings;
        playnImage = ((PlaynImage)(image));
        playnCoreImage = ((CoreImage)(playnImage.getImage()));
        if (!playnCoreImage.isReady() || playnCoreImage.width() + playnCoreImage.height() <= 0) {
            this.handleTimeout(name);
            return false;
        }
        if (!image.isReady()) {
            image.init_1_Object(image.getImage());
            if (!image.isReady()) {
                PreLogUtil_put(JR_concat(JR_ofString(JR_lit("Waiting for Not Ready Image: ")), JR_ofString(image.getName())), this, this.ISREADY);
            }
        }
        commonStrings = CommonStrings_getInstance();
        PreLogUtil_put(JR_concat(JR_ofString(this.COMPLETE), JR_ofString(image.getName())), this, commonStrings.SUCCESS);
        return true;
   }
   virtual void handleTimeout(JString name)
   {
   }
   virtual void waitForAll()
   {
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


