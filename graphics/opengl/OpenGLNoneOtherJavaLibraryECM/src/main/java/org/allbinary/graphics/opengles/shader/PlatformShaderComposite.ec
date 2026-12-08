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
import "ShaderComposite"
import "NullOpenGLProcessorFactory"
import "Shader"
import "CompositeShaderUpdater"
import "ShaderInitializer"
import "ModelViewProjection"
import "OpenGLProcessor"

public class PlatformShaderComposite : ShaderComposite
{
public:
   PlatformShaderComposite jinit_PlatformShaderComposite_7(JString requiresOpenGLVersion, Shader * shaderArray, CompositeShaderUpdater compositeShaderUpdater, ShaderInitializer shaderInitializer, ModelViewProjection modelViewProjection, OpenGLProcessor colorOpenGLProcessor, OpenGLProcessor vertexOpenGLProcessor)
   {
      {
        jinit_ShaderComposite_8(requiresOpenGLVersion, (void *)(shaderArray), compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, NullOpenGLProcessorFactory_getInstance());
      }
      return this;
   }
};


void PlatformShaderComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


