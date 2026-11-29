// Generated Code Do Not Modify
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class FixedPoint : JObject
{
public:
   int ONE;

   void jfields_FixedPoint()
   {
    this.ONE = 1 << 16;
   }

   FixedPoint jinit_FixedPoint_0()
   {
      jinit_JObject_0();
      jfields_FixedPoint();
      return this;
   }
   virtual int toFixed_1_double(double val)
   {
        return ((int) (val * 65536.0));
   }
   virtual int toFixed_1_float(float val)
   {
        return ((int) (val * 65536.0f));
   }
   virtual int mul(int a, int b)
   {
        return ((int) ((((int64) a) * ((int64) b)) >> 16));
   }
   virtual int div(int a, int b)
   {
        return ((int) (((((int64) a)) << 16) / ((int64) b)));
   }
   virtual int toInt(int fixed)
   {
        return fixed >> 16;
   }
};

FixedPoint FixedPoint_instance;

void FixedPoint_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FixedPoint_instance = (FixedPoint { }).jinit_FixedPoint_0();
}

FixedPoint FixedPoint_getInstance()
{
        return (FixedPoint_jclinit(), FixedPoint_instance);
}


