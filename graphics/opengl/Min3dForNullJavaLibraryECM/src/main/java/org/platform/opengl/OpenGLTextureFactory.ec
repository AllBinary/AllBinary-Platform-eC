// Generated Code Do Not Modify
// package org.platform.opengl
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PlatformTextureBaseFactory"
import "OpenGLGLUUtils"
import "GL10"
import "Image"

public class OpenGLTextureFactory : PlatformTextureBaseFactory
{
public:
   OpenGLGLUUtils gluUtils;

   void jfields_OpenGLTextureFactory()
   {
    this.gluUtils = OpenGLGLUUtils_getInstance();
   }
   OpenGLTextureFactory jinit_OpenGLTextureFactory_0()
   {
      jinit_PlatformTextureBaseFactory_0();
      jfields_OpenGLTextureFactory();
      {
      }
      return this;
   }
   virtual void load(JObject gl, int target, int level, Image image, int border, bool flip)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

OpenGLTextureFactory OpenGLTextureFactory_instance;

void OpenGLTextureFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLTextureFactory_instance = (OpenGLTextureFactory { }).jinit_OpenGLTextureFactory_0();
}

OpenGLTextureFactory OpenGLTextureFactory_getInstance()
{
        return (OpenGLTextureFactory_jclinit(), OpenGLTextureFactory_instance);
}


