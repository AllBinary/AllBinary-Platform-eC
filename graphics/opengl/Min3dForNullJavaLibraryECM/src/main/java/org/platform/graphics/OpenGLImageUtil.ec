// Generated Code Do Not Modify
// package org.platform.graphics
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OpenGLImageUtilBase"

public class OpenGLImageUtil : OpenGLImageUtilBase
{
public:

   OpenGLImageUtil jinit_OpenGLImageUtil_0()
   {
      jinit_OpenGLImageUtilBase_0();
      return this;
   }
};

OpenGLImageUtil OpenGLImageUtil_instance;

void OpenGLImageUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLImageUtil_instance = (OpenGLImageUtil { }).jinit_OpenGLImageUtil_0();
}

OpenGLImageUtil OpenGLImageUtil_getInstance()
{
        return (OpenGLImageUtil_jclinit(), OpenGLImageUtil_instance);
}


