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

public class ProcessingFrameIndexFactory : JObject
{
public:
   ProcessingFrameIndexFactory jinit_ProcessingFrameIndexFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int64 ProcessingFrameIndexFactory_currentFrame = 0LL;

void ProcessingFrameIndexFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

// synchronized
int64 ProcessingFrameIndexFactory_next()
{
      int64 jtemp1;
        jtemp1 = ProcessingFrameIndexFactory_currentFrame; ProcessingFrameIndexFactory_currentFrame++;
        return jtemp1;
}


