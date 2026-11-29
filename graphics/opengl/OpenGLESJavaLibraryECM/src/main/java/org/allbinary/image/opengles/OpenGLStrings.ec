// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class OpenGLStrings : JObject
{
public:
   JString GL_ERROR_LABEL;
   JString SET;

   void jfields_OpenGLStrings()
   {
    this.GL_ERROR_LABEL = JR_lit("GLError: ");
    this.SET = JR_lit("set(GL10)");
   }

   OpenGLStrings jinit_OpenGLStrings_0()
   {
      jinit_JObject_0();
      jfields_OpenGLStrings();
      return this;
   }
};

OpenGLStrings OpenGLStrings_instance;

void OpenGLStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLStrings_instance = (OpenGLStrings { }).jinit_OpenGLStrings_0();
}

OpenGLStrings OpenGLStrings_getInstance()
{
        return (OpenGLStrings_jclinit(), OpenGLStrings_instance);
}


