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

public class ColorAttributePointerOpenGLProcessor : ObjectThreedOpenGLProcessor
{
public:
   ColorAttributePointerOpenGLProcessor jinit_ColorAttributePointerOpenGLProcessor_0()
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

ColorAttributePointerOpenGLProcessor ColorAttributePointerOpenGLProcessor_instance;

void ColorAttributePointerOpenGLProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ColorAttributePointerOpenGLProcessor_instance = (ColorAttributePointerOpenGLProcessor { }).jinit_ColorAttributePointerOpenGLProcessor_0();
}

ColorAttributePointerOpenGLProcessor ColorAttributePointerOpenGLProcessor_getInstance()
{
        return (ColorAttributePointerOpenGLProcessor_jclinit(), ColorAttributePointerOpenGLProcessor_instance);
}


