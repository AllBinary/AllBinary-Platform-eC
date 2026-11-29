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
import "NoDecimalTrigTable"

public class AxisMathVectorUtil : JObject
{
public:
   NoDecimalTrigTable noDecimalTrigTable;

   void jfields_AxisMathVectorUtil()
   {
    this.noDecimalTrigTable = NoDecimalTrigTable_getInstance();
   }

   AxisMathVectorUtil jinit_AxisMathVectorUtil_0()
   {
      jinit_JObject_0();
      jfields_AxisMathVectorUtil();
      return this;
   }
   virtual int64 calculateX(int64 magnitude, int angle)
   {
        return magnitude * this.noDecimalTrigTable.cos(angle) / 10LL;
   }
   virtual int64 calculateY(int64 magnitude, int angle)
   {
        return magnitude * this.noDecimalTrigTable.sin(angle) / 10LL;
   }
   virtual int64 calculateZ(int64 magnitude, int otherAngle)
   {
        return magnitude * this.noDecimalTrigTable.sin(otherAngle) / 10LL;
   }
};

AxisMathVectorUtil AxisMathVectorUtil_instance;

void AxisMathVectorUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AxisMathVectorUtil_instance = (AxisMathVectorUtil { }).jinit_AxisMathVectorUtil_0();
}

AxisMathVectorUtil AxisMathVectorUtil_getInstance()
{
        return (AxisMathVectorUtil_jclinit(), AxisMathVectorUtil_instance);
}


