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
import "OpenGLProcessor"
import "Shader"
import "ShaderInitializer"
import "CompositeShaderUpdater"
import "ModelViewProjection"
import "NullOpenGLProcessorFactory"
import "NullOpenGLTextureProcessor"
import "OpenGLObject3dProcessor"
import "StringUtil"
import "GL10"

public class ShaderComposite : JObject
{
public:
   OpenGLProcessor disableProgramShaderOpenGLProcessor;
   JString requiresOpenGLVersion;
   Shader * shaderArray;
   ShaderInitializer shaderInitializer;
   CompositeShaderUpdater compositeShaderUpdater;
   ModelViewProjection modelViewProjection;
   OpenGLProcessor colorOpenGLProcessor;
   OpenGLProcessor vertexOpenGLProcessor;
   OpenGLProcessor useProgramShaderOpenGLProcessor;
   OpenGLProcessor shaderMatrixOpenGLProcessor;
   OpenGLProcessor colorEnableVertexAttribArrayOpenGLProcessor;
   OpenGLProcessor normalEnableVertexAttribArrayOpenGLProcessor;
   OpenGLProcessor vertexEnableVertexAttribArrayOpenGLProcessor;
   OpenGLProcessor textureEnableVertexAttribArrayOpenGLProcessor;
   OpenGLProcessor colorDisableVertexAttribArrayOpenGLProcessor;
   OpenGLProcessor normalDisableVertexAttribArrayOpenGLProcessor;
   OpenGLProcessor vertexDisableVertexAttribArrayOpenGLProcessor;
   OpenGLProcessor textureDisableVertexAttribArrayOpenGLProcessor;
   OpenGLObject3dProcessor uniformLightPositionOpenGLProcessor;
   OpenGLObject3dProcessor uniformLightColorOpenGLProcessor;
   OpenGLObject3dProcessor uniformCameraPositionOpenGLProcessor;
   OpenGLObject3dProcessor uniformTextureUnitOpenGLProcessor;
   int programHandle;

   void jfields_ShaderComposite()
   {
    this.useProgramShaderOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
    this.shaderMatrixOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
    this.colorEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
    this.normalEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
    this.vertexEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
    this.textureEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
    this.colorDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
    this.normalDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
    this.vertexDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
    this.textureDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_getInstance();
    this.uniformLightPositionOpenGLProcessor = NullOpenGLTextureProcessor_getInstance();
    this.uniformLightColorOpenGLProcessor = NullOpenGLTextureProcessor_getInstance();
    this.uniformCameraPositionOpenGLProcessor = NullOpenGLTextureProcessor_getInstance();
    this.uniformTextureUnitOpenGLProcessor = NullOpenGLTextureProcessor_getInstance();
   }
   ShaderComposite jinit_ShaderComposite_8(JString requiresOpenGLVersion, Shader * shaderArray, CompositeShaderUpdater compositeShaderUpdater, ShaderInitializer shaderInitializer, ModelViewProjection modelViewProjection, OpenGLProcessor colorOpenGLProcessor, OpenGLProcessor vertexOpenGLProcessor, OpenGLProcessor disableProgramShaderOpenGLProcessor)
   {
      jinit_JObject_0();
      jfields_ShaderComposite();
      {
        this.requiresOpenGLVersion = requiresOpenGLVersion;
        this.shaderArray = shaderArray;
        this.shaderInitializer = shaderInitializer;
        this.compositeShaderUpdater = compositeShaderUpdater;
        this.modelViewProjection = modelViewProjection;
        this.colorOpenGLProcessor = colorOpenGLProcessor;
        this.vertexOpenGLProcessor = vertexOpenGLProcessor;
        this.disableProgramShaderOpenGLProcessor = disableProgramShaderOpenGLProcessor;
      }
      return this;
   }
   virtual void init(JObject gl)
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        this.programHandle = this.shaderInitializer.init(gl, (void *)(this.shaderArray), (void *)(jtemp1.getArrayInstance()));
   }
};


void ShaderComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


