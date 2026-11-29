/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ShaderComposite"

public class OpenGLVersionValidator : JObject
{
public:
   int EGL_CONTEXT_CLIENT_VERSION_VALUE;

   void jfields_OpenGLVersionValidator()
   {
    this.EGL_CONTEXT_CLIENT_VERSION_VALUE = -1;
   }

   OpenGLVersionValidator jinit_OpenGLVersionValidator_0()
   {
      jinit_JObject_0();
      jfields_OpenGLVersionValidator();
      return this;
   }
   virtual bool isGL31OrHigher()
   {
        return false;
   }
   virtual bool isAvailable(JString glVersionRequired)
   {
        return false;
   }
   virtual void setShaderComposite(ShaderComposite shaderComposite, JObject anyType)
   {
   }
};

OpenGLVersionValidator OpenGLVersionValidator_instance;

void OpenGLVersionValidator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLVersionValidator_instance = (OpenGLVersionValidator { }).jinit_OpenGLVersionValidator_0();
}

OpenGLVersionValidator OpenGLVersionValidator_getInstance()
{
        return (OpenGLVersionValidator_jclinit(), OpenGLVersionValidator_instance);
}


