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
import "AllBinaryEventObject"
import "BufferedImage"

public class CapturedImageWorkerResultsEvent : AllBinaryEventObject
{
public:
   Long frame;
   BufferedImage bufferedImage;
   CapturedImageWorkerResultsEvent jinit_CapturedImageWorkerResultsEvent_3(JObject anyType, Long frame, BufferedImage bufferedImage)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
        this.frame = frame;
        this.setBufferedImage(bufferedImage);
      }
      return this;
   }
   virtual BufferedImage getBufferedImage()
   {
        return this.bufferedImage;
   }
   void setBufferedImage(BufferedImage bufferedImage)
   {
        this.bufferedImage = bufferedImage;
   }
   virtual Long getFrame()
   {
        return this.frame;
   }
};


void CapturedImageWorkerResultsEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


