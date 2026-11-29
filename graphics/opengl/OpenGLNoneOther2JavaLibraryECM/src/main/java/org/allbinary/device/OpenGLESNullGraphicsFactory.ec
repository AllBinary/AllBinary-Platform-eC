// Generated Code Do Not Modify
// package org.allbinary.device
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OpenGLESGraphics"

public class OpenGLESNullGraphicsFactory : JObject
{
public:

   OpenGLESNullGraphicsFactory jinit_OpenGLESNullGraphicsFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

OpenGLESGraphics OpenGLESNullGraphicsFactory_instance;

void OpenGLESNullGraphicsFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLESNullGraphicsFactory_instance = (OpenGLESGraphics { }).jinit_OpenGLESGraphics_0();
}

OpenGLESGraphics OpenGLESNullGraphicsFactory_getInstance()
{
        return (OpenGLESNullGraphicsFactory_jclinit(), OpenGLESNullGraphicsFactory_instance);
}


