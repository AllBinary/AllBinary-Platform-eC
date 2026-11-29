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
import "OpenGLESImageProcessor"
import "GL10"

public class ModifierOpenGLESImageProcessor : OpenGLESImageProcessor
{
public:

   ModifierOpenGLESImageProcessor jinit_ModifierOpenGLESImageProcessor_0()
   {
      jinit_OpenGLESImageProcessor_0();
      return this;
   }
   virtual void colorMask(JObject gl, float red, float green, float blue, float alpha)
   {
        ((void (*)(void *, float, float, float, float))JR_method(gl, "glColor4f"))(gl, red, green, blue, alpha);
   }
};

ModifierOpenGLESImageProcessor ModifierOpenGLESImageProcessor_instanceC;

void ModifierOpenGLESImageProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ModifierOpenGLESImageProcessor_instanceC = (ModifierOpenGLESImageProcessor { }).jinit_ModifierOpenGLESImageProcessor_0();
}

ModifierOpenGLESImageProcessor ModifierOpenGLESImageProcessor_getInstance()
{
        return (ModifierOpenGLESImageProcessor_jclinit(), ModifierOpenGLESImageProcessor_instanceC);
}


