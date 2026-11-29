// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Image"

public class OpenGLUtil : JObject
{
public:

   OpenGLUtil jinit_OpenGLUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual Image addImage(Image image)
   {
        return image;
   }
   virtual void clear()
   {
   }
   virtual void addRunnable(JObject runnable)
   {
   }
};

OpenGLUtil OpenGLUtil_instance;

void OpenGLUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLUtil_instance = (OpenGLUtil { }).jinit_OpenGLUtil_0();
}

OpenGLUtil OpenGLUtil_getInstance()
{
        return (OpenGLUtil_jclinit(), OpenGLUtil_instance);
}


