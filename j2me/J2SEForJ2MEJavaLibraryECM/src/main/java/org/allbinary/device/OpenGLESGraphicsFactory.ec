// Generated Code Do Not Modify
// package org.allbinary.device
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OpenGLESNullGraphicsFactory"
import "OpenGLESGraphics"

public class OpenGLESGraphicsFactory : JObject
{
public:

   OpenGLESGraphicsFactory jinit_OpenGLESGraphicsFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual OpenGLESGraphics getOpenGLESGraphicsInstance()
   {
        return OpenGLESNullGraphicsFactory_getInstance();
   }
};


void OpenGLESGraphicsFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


