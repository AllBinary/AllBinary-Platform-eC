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

public class ImageStrings : JObject
{
public:
   JString PNG;
   JString PNG_EXTENSION;

   void jfields_ImageStrings()
   {
    this.PNG = JR_lit("PNG");
    this.PNG_EXTENSION = JR_lit(".png");
   }

   ImageStrings jinit_ImageStrings_0()
   {
      jinit_JObject_0();
      jfields_ImageStrings();
      return this;
   }
};

ImageStrings ImageStrings_instance;

void ImageStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageStrings_instance = (ImageStrings { }).jinit_ImageStrings_0();
}

ImageStrings ImageStrings_getInstance()
{
        return (ImageStrings_jclinit(), ImageStrings_instance);
}


