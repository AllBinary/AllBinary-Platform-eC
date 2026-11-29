// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class MathUtil : JObject
{
public:
   int ACCURACY;

   void jfields_MathUtil()
   {
    this.ACCURACY = 100;
   }

   MathUtil jinit_MathUtil_0()
   {
      jinit_JObject_0();
      jfields_MathUtil();
      return this;
   }
   virtual int getTotalDigits(int digits)
   {
        int total;
        total = 0;
        while (digits > 0) {
            digits = digits / 10;
            total++;
        }
        return total;
   }
   virtual int sqrt(int value)
   {
        int accumulated;
        int result;
        if (value <= 1) {
            return value;
        }
        accumulated = value >> 1;
        result = (accumulated + (value / accumulated)) >> 1;
        do {
            accumulated = result;
            result = (accumulated + (value / accumulated)) >> 1;
        } while (accumulated > result);
        return accumulated;
   }
   virtual double sqrtd(int x)
   {
        double result;
        if (x == 0) {
            return ((double) 0.0f);
        }
        if (x < 0) {
            return ((double) (-1.0f));
        }
        result = ((double) x);
        { int index; for (index = 0; index < this.ACCURACY; index++) {
            result = (result + (((double) x) / result)) / 2.0;
        } }
        return result;
   }
   virtual int abs(int value)
   {
        return ((value < 0) ? -value : value);
   }
   virtual int64 abslong(int64 value)
   {
        return ((value < 0LL) ? -value : value);
   }
   virtual int min(int value, int value2)
   {
        return ((value <= value2) ? value : value2);
   }
   virtual int max(int value, int value2)
   {
        return ((value >= value2) ? value : value2);
   }
};

MathUtil MathUtil_instance;

void MathUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MathUtil_instance = (MathUtil { }).jinit_MathUtil_0();
}

MathUtil MathUtil_getInstance()
{
        return (MathUtil_jclinit(), MathUtil_instance);
}


