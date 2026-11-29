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
import "BufferedImage"
import "File"

public class ImageProcessorInput : JObject
{
public:
   BufferedImage * bufferedImageArray;
   File * files;
   ImageProcessorInput jinit_ImageProcessorInput_2(File * files, BufferedImage * bufferedImageArray)
   {
      {
        jinit_JObject_0();
        this.bufferedImageArray = bufferedImageArray;
        this.files = files;
      }
      return this;
   }
   virtual BufferedImage * getBufferedImageArray()
   {
        return this.bufferedImageArray;
   }
   virtual File * getFiles()
   {
        return this.files;
   }
};


void ImageProcessorInput_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


