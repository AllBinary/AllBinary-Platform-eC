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
// package org.allbinary.logic.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class J2SEMath : JObject
{
public:

   J2SEMath jinit_J2SEMath_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual int round(float value)
   {
        return ((int) floor((value) + 0.5f));
   }
   virtual float abs(float value)
   {
        return ((value < 0.0f) ? -value : value);
   }
   virtual double absdouble(double value)
   {
        return ((value < 0.0) ? -value : value);
   }
};

J2SEMath J2SEMath_instance;

void J2SEMath_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   J2SEMath_instance = (J2SEMath { }).jinit_J2SEMath_0();
}

J2SEMath J2SEMath_getInstance()
{
        return (J2SEMath_jclinit(), J2SEMath_instance);
}


