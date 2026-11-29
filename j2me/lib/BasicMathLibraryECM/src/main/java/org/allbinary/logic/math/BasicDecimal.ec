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
// package org.allbinary.logic.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ScaleFactorFactory"

public class BasicDecimal : JObject
{
public:
   int64 units;
   int scaled;
   int factor;
   int factorValue;

   void jfields_BasicDecimal()
   {
      ScaleFactorFactory jtemp1;
      ScaleFactorFactory jtemp2;
    jtemp1 = ScaleFactorFactory_getInstance();
    this.factor = jtemp1.DEFAULT_SCALE_FACTOR;
    jtemp2 = ScaleFactorFactory_getInstance();
    this.factorValue = jtemp2.DEFAULT_SCALE_VALUE;
   }
   BasicDecimal jinit_BasicDecimal_1(int64 units)
   {
      jinit_JObject_0();
      jfields_BasicDecimal();
      {
        this.units = units;
        this.updateScaled();
      }
      return this;
   }
   virtual void setint(int value)
   {
        this.units = ((int64) value);
        this.updateScaled();
   }
   virtual void setlong(int64 value)
   {
        this.units = value;
        this.updateScaled();
   }
   virtual void set_(BasicDecimal bigDecimal)
   {
        this.units = bigDecimal.getUnscaled();
        this.updateScaled();
   }
   virtual void addint(int value)
   {
        this.units = this.units + ((int64) value);
        this.updateScaled();
   }
   virtual void addlong(int64 value)
   {
        this.units = this.units + value;
        this.updateScaled();
   }
   virtual void add(BasicDecimal bigDecimal)
   {
        this.units = this.units + bigDecimal.getUnscaled();
        this.updateScaled();
   }
   virtual void subtractint(int value)
   {
        this.units = this.units - ((int64) value);
        this.updateScaled();
   }
   virtual void subtractlong(int64 value)
   {
        this.units = this.units - value;
        this.updateScaled();
   }
   virtual void subtract(BasicDecimal bigDecimal)
   {
        this.units = this.units - bigDecimal.getUnscaled();
        this.updateScaled();
   }
   virtual void multiplyint(int value)
   {
        this.units = this.units * ((int64) value);
        this.updateScaled();
   }
   virtual void multiplylong(int64 value)
   {
        this.units = this.units * value;
        this.updateScaled();
   }
   virtual void multiply(BasicDecimal bigDecimal)
   {
        this.units = this.units * bigDecimal.getUnscaled();
        this.updateScaled();
   }
   virtual void divideint(int value)
   {
        this.units = this.units / ((int64) value);
        this.updateScaled();
   }
   virtual void dividelong(int64 value)
   {
        this.units = this.units / value;
        this.updateScaled();
   }
   virtual void divide(BasicDecimal bigDecimal)
   {
        this.units = this.units / bigDecimal.getUnscaled();
        this.updateScaled();
   }
   virtual int64 getUnscaled()
   {
        return this.units;
   }
   void updateScaled()
   {
        this.scaled = ((int) (this.units / ((int64) this.factorValue)));
   }
   virtual int getScaled()
   {
        return this.scaled;
   }
   virtual JString toString()
   {
        return JR_ofLong(this.units);
   }
   virtual int getScaledFactor()
   {
        return this.factor;
   }
   virtual int getScaledFactorValue()
   {
        return this.factorValue;
   }
};

BasicDecimal BasicDecimal_ZERO_BIGDECIMAL;

void BasicDecimal_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicDecimal_ZERO_BIGDECIMAL = (BasicDecimal { }).jinit_BasicDecimal_1(0);
}

BasicDecimal BasicDecimal_createBigDecimal(BasicDecimal bigDecimal)
{
        return (BasicDecimal { }).jinit_BasicDecimal_1(bigDecimal.getUnscaled());
}


