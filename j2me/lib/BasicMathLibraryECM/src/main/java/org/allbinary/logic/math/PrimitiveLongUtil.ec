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
import "NullUtil"
import "LogUtil"
import "CommonStrings"
import "PrimitiveLongSingleton"
import "MathUtil"

public class PrimitiveLongUtil : JObject
{
public:
   LogUtil logUtil;
   int powerOfTen;
   int maxValue;
   int maxDigits;
   uint16 * charArray;
   int currentTotalDigits;
   PrimitiveLongSingleton primitiveLongSingleton;

   void jfields_PrimitiveLongUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.primitiveLongSingleton = PrimitiveLongSingleton_getInstance();
   }
   PrimitiveLongUtil jinit_PrimitiveLongUtil_2(int powerOfTen, JObject unused)
   {
      MathUtil jtemp2;
      jinit_JObject_0();
      jfields_PrimitiveLongUtil();
      {
        jtemp2 = MathUtil_getInstance();
        this.maxDigits = jtemp2.getTotalDigits(powerOfTen);
        this.powerOfTen = powerOfTen;
        this.maxValue = (powerOfTen * 10) - 1;
        this.charArray = ((uint16 *) JR_newArray(sizeof(uint16), this.maxDigits));
      }
      return this;
   }
   virtual uint16 * getCharArray(int value)
   {
      int jtemp3;
        int index;
        int div;
        int lastValue;
        if (value < 10) {
            this.setCurrentTotalDigits(1);
            return this.primitiveLongSingleton.NUMBER_CHAR_ARRAYS[JR_index((void *)(this.primitiveLongSingleton.NUMBER_CHAR_ARRAYS), value)];
        }
        if (value > this.maxValue) {
            this.setCurrentTotalDigits(3);
            return this.primitiveLongSingleton.UNK;
        }
        index = 0;
        div = this.powerOfTen;
        lastValue = 0;
        while (div >= 1) {
            int digit;
            digit = (value - lastValue) / div;
            if (digit >= 0 && digit < 10) {
                if (digit == 0 && index == 0) {
                } else {
                    jtemp3 = index; index++;
                    this.charArray[JR_index((void *)(this.charArray), jtemp3)] = this.primitiveLongSingleton.NUMBER_CHAR_ARRAY[JR_index((void *)(this.primitiveLongSingleton.NUMBER_CHAR_ARRAY), digit)];
                }
                lastValue += digit * div;
            }
            div = div / 10;
        }
        this.setCurrentTotalDigits(index);
        return this.charArray;
   }
   void setCurrentTotalDigits(int currentTotalDigits)
   {
        this.currentTotalDigits = currentTotalDigits;
   }
   virtual int getCurrentTotalDigits()
   {
        return this.currentTotalDigits;
   }
   virtual int getMaxDigits()
   {
        return this.maxDigits;
   }
};


void PrimitiveLongUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

PrimitiveLongUtil PrimitiveLongUtil_createPowerOfTen(int powerOfTen)
{
      NullUtil jtemp1;
        PrimitiveLongUtil primitiveLongUtil;
        jtemp1 = NullUtil_getInstance();
        primitiveLongUtil = (PrimitiveLongUtil { }).jinit_PrimitiveLongUtil_2(powerOfTen, jtemp1.NULL_OBJECT);
        if (powerOfTen % 10 != 0) {
            LogUtil logUtil;
            CommonStrings commonStrings;
            logUtil = LogUtil_getInstance();
            commonStrings = CommonStrings_getInstance();
            logUtil.put(commonStrings.EXCEPTION, primitiveLongUtil, commonStrings.CONSTRUCTOR, (Exception { }).jinit_Exception_1(JR_lit("Max must be power of 10")));
        }
        return primitiveLongUtil;
}


