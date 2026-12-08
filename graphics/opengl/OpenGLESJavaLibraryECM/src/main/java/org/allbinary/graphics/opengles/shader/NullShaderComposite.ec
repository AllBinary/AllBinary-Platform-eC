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
import "GL10"
import "OpenGLCapabilities"
import "Shader"
import "CompositeShaderUpdater"
import "ShaderInitializer"
import "ModelViewProjection"
import "NullOpenGLProcessorFactory"
import "OpenGLProcessor"

public class NullShaderComposite : ShaderComposite
{
public:
   NullShaderComposite jinit_NullShaderComposite_8(JString requiresOpenGLVersion, Shader * shaderArray, CompositeShaderUpdater compositeShaderUpdater, ShaderInitializer shaderInitializer, ModelViewProjection modelViewProjection, OpenGLProcessor colorOpenGLProcessor, OpenGLProcessor vertexOpenGLProcessor, OpenGLProcessor disableProgramShaderOpenGLProcessor)
   {
      {
        jinit_ShaderComposite_8(requiresOpenGLVersion, (void *)(shaderArray), compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor);
        this.useProgramShaderOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
      }
      return this;
   }
};

NullShaderComposite NullShaderComposite_instance;

void NullShaderComposite_jclinit()
{
   static bool jdone = false;
      OpenGLCapabilities jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = OpenGLCapabilities_getInstance();
    
   NullShaderComposite_instance = null /* Java anonymous class of NullShaderComposite: not converted */;
}

ShaderComposite NullShaderComposite_getInstance()
{
        return (NullShaderComposite_jclinit(), NullShaderComposite_instance);
}


