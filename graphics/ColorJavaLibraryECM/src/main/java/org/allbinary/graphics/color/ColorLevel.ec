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
// package org.allbinary.graphics.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ColorLevel : JObject
{
public:
   ColorLevel jinit_ColorLevel_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int ColorLevel_COLOR_MASK = 0x00FFFFFF;
int ColorLevel_MIN = 0x44;
int ColorLevel_AVG = 0x77;
int ColorLevel_LIGHT = 0xAA;
int ColorLevel_HIGH = 0xEE;

void ColorLevel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


