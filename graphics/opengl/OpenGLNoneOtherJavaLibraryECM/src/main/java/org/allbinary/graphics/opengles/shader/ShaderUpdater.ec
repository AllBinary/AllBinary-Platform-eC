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
// package org.allbinary.graphics.opengles.shader
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonStrings"
import "RendererStrings"
import "GL10"
import "EGLConfig"

public class ShaderUpdater : JObject
{
public:
   CommonStrings commonStrings;
   RendererStrings rendererStrings;

   void jfields_ShaderUpdater()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.rendererStrings = RendererStrings_getInstance();
   }

   ShaderUpdater jinit_ShaderUpdater_0()
   {
      jinit_JObject_0();
      jfields_ShaderUpdater();
      return this;
   }
   virtual void onSurfaceCreated(JObject gl, EGLConfig eglConfig)
   {
   }
};

ShaderUpdater ShaderUpdater_instance;

void ShaderUpdater_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ShaderUpdater_instance = (ShaderUpdater { }).jinit_ShaderUpdater_0();
}

ShaderUpdater ShaderUpdater_getInstance()
{
        return (ShaderUpdater_jclinit(), ShaderUpdater_instance);
}


