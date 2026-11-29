// Generated Code Do Not Modify
// package org.platform.opengl
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GL10"

public class OpenGLGLU : JObject
{
public:

   OpenGLGLU jinit_OpenGLGLU_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void gluLookAt(JObject gl, float eyeX, float eyeY, float eyeZ, float centerX, float centerY, float centerZ, float upX, float upY, float upZ)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int gluProject(JObject gl, float objX, float objY, float objZ, float * model, int modelOffset, float * project, int projectOffset, int * view, int viewOffset, float * win, int winOffset)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual int gluUnProject(JObject gl, float winX, float winY, float winZ, float * model, int modelOffset, float * project, int projectOffset, int * view, int viewOffset, float * obj, int objOffset)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void glFrustumf(JObject gl, float lt, float rt, float btm, float top, float zNear, float zFar)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

OpenGLGLU OpenGLGLU_instance;

void OpenGLGLU_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLGLU_instance = (OpenGLGLU { }).jinit_OpenGLGLU_0();
}

OpenGLGLU OpenGLGLU_getInstance()
{
        return (OpenGLGLU_jclinit(), OpenGLGLU_instance);
}


