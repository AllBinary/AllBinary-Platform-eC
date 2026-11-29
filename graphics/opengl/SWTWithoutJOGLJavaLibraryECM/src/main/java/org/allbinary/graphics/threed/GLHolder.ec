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
// package org.allbinary.graphics.threed
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class GLHolder : JObject
{
public:
   bool isCreated;

   void jfields_GLHolder()
   {
    this.isCreated = true;
   }
   GLHolder jinit_GLHolder_0()
   {
      jinit_JObject_0();
      jfields_GLHolder();
      {
      }
      return this;
   }
   virtual void runOnSurfaceCreated(JObject renderer)
   {
   }
   virtual void runOnSurfaceChanged(JObject renderer, int width, int height)
   {
   }
   virtual void run(JObject renderer)
   {
   }
};


void GLHolder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


