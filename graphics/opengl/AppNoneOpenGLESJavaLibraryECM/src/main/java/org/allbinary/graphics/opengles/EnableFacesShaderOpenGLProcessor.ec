// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ObjectThreedOpenGLProcessor"
import "GL10"

public class EnableFacesShaderOpenGLProcessor : ObjectThreedOpenGLProcessor
{
public:
   EnableFacesShaderOpenGLProcessor jinit_EnableFacesShaderOpenGLProcessor_0()
   {
      jinit_ObjectThreedOpenGLProcessor_0();
      {
      }
      return this;
   }
   virtual void process(JObject gl, JObject anyType)
   {
   }
};

EnableFacesShaderOpenGLProcessor EnableFacesShaderOpenGLProcessor_instance;

void EnableFacesShaderOpenGLProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   EnableFacesShaderOpenGLProcessor_instance = (EnableFacesShaderOpenGLProcessor { }).jinit_EnableFacesShaderOpenGLProcessor_0();
}

EnableFacesShaderOpenGLProcessor EnableFacesShaderOpenGLProcessor_getInstance()
{
        return (EnableFacesShaderOpenGLProcessor_jclinit(), EnableFacesShaderOpenGLProcessor_instance);
}


