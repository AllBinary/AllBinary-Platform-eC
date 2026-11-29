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

public class ImageCompleteUtil : JObject
{
public:

   ImageCompleteUtil jinit_ImageCompleteUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void waitForImage(Image image, JString name)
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


