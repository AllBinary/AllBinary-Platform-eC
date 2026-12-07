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
import "MathVector"
import "BasicDecimal"
import "YAxisMathVectorUtil"

public class YAxisMathVector : MathVector
{
public:
   YAxisMathVector jinit_YAxisMathVector_2(BasicDecimal magnitudeBasicDecimal, int direction)
   {
      {
        jinit_MathVector_2(magnitudeBasicDecimal, direction);
        this.calculate();
      }
      return this;
   }
   virtual BasicDecimal getResult()
   {
        return this.resultBasicDecimal;
   }
   void calculate()
   {
      BasicDecimal jtemp1;
        int64 result;
        jtemp1 = this.getMagnitude();
        result = YAxisMathVectorUtil_calculate(jtemp1.getUnscaled(), this.getDirection());
        this.resultBasicDecimal = (BasicDecimal { }).jinit_BasicDecimal_1(result);
   }
};


void YAxisMathVector_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


