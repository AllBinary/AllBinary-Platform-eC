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
// package org.allbinary.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"

public class CustomMapGeneratorBase : JObject
{
public:

   CustomMapGeneratorBase jinit_CustomMapGeneratorBase_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void copyMapIntoCustomMap()
   {
   }
   virtual int * * getCustomMapArray()
   {
      NullUtil jtemp1;
        jtemp1 = NullUtil_getInstance();
        return jtemp1.NULL_INT_ARRAY_ARRAY;
   }
   virtual int getCustomType(int column, int row, int currentType)
   {
        return -1;
   }
};


void CustomMapGeneratorBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


