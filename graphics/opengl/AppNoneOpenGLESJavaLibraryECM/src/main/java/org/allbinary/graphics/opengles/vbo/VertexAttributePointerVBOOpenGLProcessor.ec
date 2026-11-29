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
// package org.allbinary.graphics.opengles.vbo
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ObjectThreedOpenGLProcessor"
import "GL10"

public class VertexAttributePointerVBOOpenGLProcessor : ObjectThreedOpenGLProcessor
{
public:
   VertexAttributePointerVBOOpenGLProcessor jinit_VertexAttributePointerVBOOpenGLProcessor_0()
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

VertexAttributePointerVBOOpenGLProcessor VertexAttributePointerVBOOpenGLProcessor_instance;

void VertexAttributePointerVBOOpenGLProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   VertexAttributePointerVBOOpenGLProcessor_instance = (VertexAttributePointerVBOOpenGLProcessor { }).jinit_VertexAttributePointerVBOOpenGLProcessor_0();
}

VertexAttributePointerVBOOpenGLProcessor VertexAttributePointerVBOOpenGLProcessor_getInstance()
{
        return (VertexAttributePointerVBOOpenGLProcessor_jclinit(), VertexAttributePointerVBOOpenGLProcessor_instance);
}


