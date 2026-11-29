/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ShapeType : JObject
{
public:
   JString name;
   ShapeType jinit_ShapeType_1(JString name)
   {
      jinit_JObject_0();
      {
        this.name = name;
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
};


void ShapeType_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


