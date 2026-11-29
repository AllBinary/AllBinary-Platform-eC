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
// package org.allbinary.graphics.displayable.screen
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GPoint"

public class DisplayPointScalar : JObject
{
public:
   DisplayPointScalar jinit_DisplayPointScalar_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual int processX(int value)
   {
        return value;
   }
   virtual int processY(int value)
   {
        return value;
   }
   virtual GPoint process(GPoint point)
   {
        return point;
   }
};

DisplayPointScalar DisplayPointScalar_instance;

void DisplayPointScalar_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DisplayPointScalar_instance = (DisplayPointScalar { }).jinit_DisplayPointScalar_0();
}

DisplayPointScalar DisplayPointScalar_getInstance()
{
        return (DisplayPointScalar_jclinit(), DisplayPointScalar_instance);
}


