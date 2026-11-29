/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2011 AllBinary 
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
// package org.allbinary.graphics.displayable
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ScalableListener"

public class BaseScalable : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ScalableListener") || JObject::jimplements(jname);
   }

   BaseScalable jinit_BaseScalable_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual float getRatio(float ratio)
   {
        return 1.0f;
   }
   virtual int getLeft(int xOffset)
   {
        return -1;
   }
   virtual int getTop(int yOffset)
   {
        return -1;
   }
   virtual void scale(float ratio)
   {
   }
};


void BaseScalable_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


