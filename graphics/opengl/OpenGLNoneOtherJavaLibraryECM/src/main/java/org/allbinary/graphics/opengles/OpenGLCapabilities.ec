/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
import "StringUtil"

public class OpenGLCapabilities : JObject
{
public:
   bool CUSTOM_GL_SURFACE_VIEW;
   JString VERSION_1_0;
   JString VERSION_1_1;
   JString VERSION_2_0;
   JString VERSION_3_0;
   JString VERSION_3_1;
   JString VERSION_3_2;
   JString VERSION_HIGHER_THAN_EXISTS;
   JString glVersion;
   int shaderVersion;
   JString glInstanceVersion;
   int maxTextureSize;

   void jfields_OpenGLCapabilities()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
    this.CUSTOM_GL_SURFACE_VIEW = true;
    this.VERSION_1_0 = JR_lit("1.0");
    this.VERSION_1_1 = JR_lit("1.1");
    this.VERSION_2_0 = JR_lit("2.0");
    this.VERSION_3_0 = JR_lit("3.0");
    this.VERSION_3_1 = JR_lit("3.1");
    this.VERSION_3_2 = JR_lit("3.2");
    this.VERSION_HIGHER_THAN_EXISTS = JR_lit("999.999");
    jtemp1 = StringUtil_getInstance();
    this.glVersion = jtemp1.EMPTY_STRING;
    this.shaderVersion = 0;
    jtemp2 = StringUtil_getInstance();
    this.glInstanceVersion = jtemp2.EMPTY_STRING;
    this.maxTextureSize = 64;
   }
   OpenGLCapabilities jinit_OpenGLCapabilities_0()
   {
      jinit_JObject_0();
      jfields_OpenGLCapabilities();
      {
      }
      return this;
   }
   virtual bool isInitialized()
   {
        return true;
   }
   virtual void initCapabilities(JObject gl)
   {
   }
   virtual bool isGlExtensionDrawTexture()
   {
        return false;
   }
   virtual JString getGlVersion()
   {
        return this.glVersion;
   }
   virtual bool isVertexBufferObjectSupport()
   {
        return false;
   }
   virtual bool isTextureSizeValid(int widthAndHeight)
   {
        return true;
   }
};

OpenGLCapabilities OpenGLCapabilities_instance;

void OpenGLCapabilities_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLCapabilities_instance = (OpenGLCapabilities { }).jinit_OpenGLCapabilities_0();
}

OpenGLCapabilities OpenGLCapabilities_getInstance()
{
        return (OpenGLCapabilities_jclinit(), OpenGLCapabilities_instance);
}


