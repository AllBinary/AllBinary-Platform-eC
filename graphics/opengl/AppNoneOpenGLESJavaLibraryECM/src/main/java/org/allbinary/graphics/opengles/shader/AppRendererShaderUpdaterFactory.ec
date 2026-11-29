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
import "ShaderUpdater"
import "ShaderComposite"
import "ShaderOpenGLProcessor"

public class AppRendererShaderUpdaterFactory : ShaderUpdater
{
public:
   ShaderComposite * NULL_SHADER_COMPOSITE_ARRAY;
   ShaderComposite * shaderCompositeArray;
   ShaderOpenGLProcessor * shaderOpenGLProcessorArray;

   void jfields_AppRendererShaderUpdaterFactory()
   {
    this.NULL_SHADER_COMPOSITE_ARRAY = ((ShaderComposite *) JR_newArray(sizeof(ShaderComposite), 0));
    this.shaderCompositeArray = this.NULL_SHADER_COMPOSITE_ARRAY;
    this.shaderOpenGLProcessorArray = ((ShaderOpenGLProcessor *) JR_newArray(sizeof(ShaderOpenGLProcessor), 0));
   }

   AppRendererShaderUpdaterFactory jinit_AppRendererShaderUpdaterFactory_0()
   {
      jinit_ShaderUpdater_0();
      jfields_AppRendererShaderUpdaterFactory();
      return this;
   }
   virtual ShaderOpenGLProcessor * getTestShaders()
   {
        return this.shaderOpenGLProcessorArray;
   }
   virtual void setShaderComposite(JObject object3d)
   {
   }
};

AppRendererShaderUpdaterFactory AppRendererShaderUpdaterFactory_instanceC;

void AppRendererShaderUpdaterFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AppRendererShaderUpdaterFactory_instanceC = (AppRendererShaderUpdaterFactory { }).jinit_AppRendererShaderUpdaterFactory_0();
}

AppRendererShaderUpdaterFactory AppRendererShaderUpdaterFactory_getInstance()
{
        return (AppRendererShaderUpdaterFactory_jclinit(), AppRendererShaderUpdaterFactory_instanceC);
}


