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

public class ImageSwtUtil : JObject
{
public:

   ImageSwtUtil jinit_ImageSwtUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};

ImageSwtUtil ImageSwtUtil_instance;

void ImageSwtUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ImageSwtUtil_instance = (ImageSwtUtil { }).jinit_ImageSwtUtil_0();
}

ImageSwtUtil ImageSwtUtil_getInstance()
{
        return (ImageSwtUtil_jclinit(), ImageSwtUtil_instance);
}


