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
// package org.allbinary.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ScreenCapture"

public class ScreenCaptureNoneFactory : JObject
{
public:

   ScreenCaptureNoneFactory jinit_ScreenCaptureNoneFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

ScreenCapture ScreenCaptureNoneFactory_instance;

void ScreenCaptureNoneFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ScreenCaptureNoneFactory_instance = (ScreenCapture { }).jinit_ScreenCapture_0();
}

ScreenCapture ScreenCaptureNoneFactory_getInstance()
{
        return (ScreenCaptureNoneFactory_jclinit(), ScreenCaptureNoneFactory_instance);
}


