/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.image.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GL10"

public class OpenGLESImageProcessor : JObject
{
public:

   OpenGLESImageProcessor jinit_OpenGLESImageProcessor_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void translate(JObject gl, float translateX, float translateY)
   {
   }
   virtual void rotate(JObject gl, float angle)
   {
   }
   virtual void scale(JObject gl, float scaleX, float scaleY)
   {
   }
   virtual void colorMask(JObject gl, float red, float green, float blue, float alpha)
   {
   }
};

OpenGLESImageProcessor OpenGLESImageProcessor_instance;

void OpenGLESImageProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   OpenGLESImageProcessor_instance = (OpenGLESImageProcessor { }).jinit_OpenGLESImageProcessor_0();
}

OpenGLESImageProcessor OpenGLESImageProcessor_getInstance()
{
        return (OpenGLESImageProcessor_jclinit(), OpenGLESImageProcessor_instance);
}


