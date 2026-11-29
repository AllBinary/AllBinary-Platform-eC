// Generated Code Do Not Modify
// package org.allbinary.device
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Graphics"
import "OpenGLSurfaceChangedInterface"
import "GraphicsInterface"
import "CommonStrings"
import "NullGL10"
import "GL10"
import "GL"
import "Font"
import "FontDebugBase"

public class OpenGLESGraphics : Graphics
{
public:
   CommonStrings commonStrings;
   JObject gl;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "OpenGLSurfaceChangedInterface") || !strcmp(jname, "GraphicsInterface") || Graphics::jimplements(jname);
   }

   void jfields_OpenGLESGraphics()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.gl = (NullGL10_jclinit(), NullGL10_NULL_GL10);
   }
   OpenGLESGraphics jinit_OpenGLESGraphics_0()
   {
      jinit_Graphics_0();
      jfields_OpenGLESGraphics();
      {
      }
      return this;
   }
   virtual void updateGL(JObject gl)
   {
   }
   virtual void set_(JObject gl)
   {
   }
   virtual void init()
   {
   }
   virtual void update()
   {
   }
   virtual void setOrthoginalMode()
   {
   }
   virtual void setCameraMode()
   {
   }
   virtual JObject getGl10()
   {
        return this.gl;
   }
   virtual void setFontDebug(Font font, FontDebugBase fontDebug)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};


void OpenGLESGraphics_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


