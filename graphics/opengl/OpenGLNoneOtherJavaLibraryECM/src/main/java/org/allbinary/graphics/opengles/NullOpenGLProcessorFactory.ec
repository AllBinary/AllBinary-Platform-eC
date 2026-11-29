// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OpenGLProcessor"

public class NullOpenGLProcessorFactory : JObject
{
public:

   NullOpenGLProcessorFactory jinit_NullOpenGLProcessorFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

OpenGLProcessor NullOpenGLProcessorFactory_instance;

void NullOpenGLProcessorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullOpenGLProcessorFactory_instance = (OpenGLProcessor { }).jinit_OpenGLProcessor_0();
}

OpenGLProcessor NullOpenGLProcessorFactory_getInstance()
{
        return (NullOpenGLProcessorFactory_jclinit(), NullOpenGLProcessorFactory_instance);
}


