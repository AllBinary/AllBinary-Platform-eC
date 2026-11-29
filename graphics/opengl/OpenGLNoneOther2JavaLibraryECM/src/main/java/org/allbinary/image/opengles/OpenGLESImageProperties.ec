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
// package org.allbinary.image.opengles
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class OpenGLESImageProperties : JObject
{
public:
   int textureID;
   float scaleX;
   float scaleY;
   float scaleX2;
   float scaleY2;
   int angle;
   float redf;
   float greenf;
   float bluef;
   float alphaf;

   void jfields_OpenGLESImageProperties()
   {
    this.textureID = -1;
    this.scaleX = 1.0f;
    this.scaleY = 1.0f;
    this.scaleX2 = 1.0f;
    this.scaleY2 = 1.0f;
    this.redf = 1.0f;
    this.greenf = 1.0f;
    this.bluef = 1.0f;
    this.alphaf = 1.0f;
   }

   OpenGLESImageProperties jinit_OpenGLESImageProperties_0()
   {
      jinit_JObject_0();
      jfields_OpenGLESImageProperties();
      return this;
   }
};


void OpenGLESImageProperties_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


