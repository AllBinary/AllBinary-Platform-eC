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
// package org.allbinary.logic.math.vector
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MathVectorInterface"
import "BasicDecimal"

public class MathVector : JObject
{
public:
   BasicDecimal magnitudeBasicDecimal;
   int direction;
   BasicDecimal resultBasicDecimal;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MathVectorInterface") || JObject::jimplements(jname);
   }
   MathVector jinit_MathVector_2(BasicDecimal magnitudeBasicDecimal, int direction)
   {
      jinit_JObject_0();
      {
        this.magnitudeBasicDecimal = magnitudeBasicDecimal;
        this.direction = direction;
      }
      return this;
   }
   virtual BasicDecimal getMagnitude()
   {
        return this.magnitudeBasicDecimal;
   }
   virtual int getDirection()
   {
        return this.direction;
   }
   virtual BasicDecimal getResult()
   {
        return this.resultBasicDecimal;
   }
};


void MathVector_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


