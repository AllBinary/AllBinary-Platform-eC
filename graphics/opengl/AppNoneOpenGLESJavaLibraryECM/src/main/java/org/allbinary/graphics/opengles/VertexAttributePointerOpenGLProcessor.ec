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
import "ObjectThreedOpenGLProcessor"
import "GL10"

public class VertexAttributePointerOpenGLProcessor : ObjectThreedOpenGLProcessor
{
public:
   VertexAttributePointerOpenGLProcessor jinit_VertexAttributePointerOpenGLProcessor_0()
   {
      jinit_ObjectThreedOpenGLProcessor_0();
      {
      }
      return this;
   }
   virtual void process(JObject gl, JObject anyType)
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
};

VertexAttributePointerOpenGLProcessor VertexAttributePointerOpenGLProcessor_instance;

void VertexAttributePointerOpenGLProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VertexAttributePointerOpenGLProcessor_instance = (VertexAttributePointerOpenGLProcessor { }).jinit_VertexAttributePointerOpenGLProcessor_0();
}

VertexAttributePointerOpenGLProcessor VertexAttributePointerOpenGLProcessor_getInstance()
{
        return (VertexAttributePointerOpenGLProcessor_jclinit(), VertexAttributePointerOpenGLProcessor_instance);
}


