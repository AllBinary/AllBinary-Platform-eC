// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class OpenGLThreadUtil : JObject
{
public:

   OpenGLThreadUtil jinit_OpenGLThreadUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void set_(JObject glSurfaceView)
   {
   }
   virtual void onPause()
   {
   }
   virtual void onResume()
   {
   }
};

OpenGLThreadUtil OpenGLThreadUtil_instance;

void OpenGLThreadUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLThreadUtil_instance = (OpenGLThreadUtil { }).jinit_OpenGLThreadUtil_0();
}

OpenGLThreadUtil OpenGLThreadUtil_getInstance()
{
        return (OpenGLThreadUtil_jclinit(), OpenGLThreadUtil_instance);
}


