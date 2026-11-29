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
import "OpenGLObject3dProcessor"

public class NullOpenGLTextureProcessor : JObject
{
public:

   NullOpenGLTextureProcessor jinit_NullOpenGLTextureProcessor_0()
   {
      jinit_JObject_0();
      return this;
   }
};

OpenGLObject3dProcessor NullOpenGLTextureProcessor_instance;

void NullOpenGLTextureProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullOpenGLTextureProcessor_instance = (OpenGLObject3dProcessor { }).jinit_OpenGLObject3dProcessor_0();
}

OpenGLObject3dProcessor NullOpenGLTextureProcessor_getInstance()
{
        return (NullOpenGLTextureProcessor_jclinit(), NullOpenGLTextureProcessor_instance);
}


