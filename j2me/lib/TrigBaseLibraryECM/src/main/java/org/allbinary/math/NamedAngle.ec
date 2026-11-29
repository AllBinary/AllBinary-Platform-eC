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
// package org.allbinary.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MathAngle"

public class NamedAngle : MathAngle
{
public:
   JString name;
   NamedAngle jinit_NamedAngle_2(short angle, JString name)
   {
      {
        jinit_MathAngle_1(angle);
        this.name = name;
      }
      return this;
   }
};


void NamedAngle_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


