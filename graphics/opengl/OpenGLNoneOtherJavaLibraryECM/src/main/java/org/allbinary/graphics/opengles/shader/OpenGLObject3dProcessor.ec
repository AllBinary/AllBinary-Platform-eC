// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"
import "GL10"

public class OpenGLObject3dProcessor : JObject
{
public:
   CommonStrings commonStrings;

   void jfields_OpenGLObject3dProcessor()
   {
    this.commonStrings = CommonStrings_getInstance();
   }

   OpenGLObject3dProcessor jinit_OpenGLObject3dProcessor_0()
   {
      jinit_JObject_0();
      jfields_OpenGLObject3dProcessor();
      return this;
   }
   virtual void process_2(JObject gl, JObject object3d)
   {
   }
   virtual void process_3(JObject gl, JObject object3d, int index)
   {
   }
};


void OpenGLObject3dProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


