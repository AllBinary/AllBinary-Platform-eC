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

public class SmallLongFactory : JObject
{
public:
   int NEGATIVE_MAX;
   int POSITIVE_MAX;
   Long * INTEGER_ARRAY;
   JString * STRING_ARRAY;
   int MIN;
   int lastMin;
   int lastNegativeMin;

   void jfields_SmallLongFactory()
   {
    this.NEGATIVE_MAX = 500;
    this.POSITIVE_MAX = 0x2D1;
    this.INTEGER_ARRAY = ((Long *) JR_newArray(sizeof(Long), this.NEGATIVE_MAX + this.POSITIVE_MAX));
    this.STRING_ARRAY = ((JString *) JR_newArray(sizeof(JString), this.NEGATIVE_MAX + this.POSITIVE_MAX));
    this.MIN = 0;
    this.lastMin = 0;
    this.lastNegativeMin = 0;
   }
   virtual void initWithRange(int value, int negativeValue)
   {
        { int index; for (index = value - 1; index >= this.lastMin; index--) {
            this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), index + this.NEGATIVE_MAX)] = (Long { }).jinit_Long_1(index);
        } }
        { int index; for (index = negativeValue - 1; index >= this.lastNegativeMin; index--) {
            this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), index)] = (Long { }).jinit_Long_1(-index);
        } }
        if (this.lastMin < value) {
            this.lastMin = value;
            this.MIN = value;
        }
        if (this.lastNegativeMin < negativeValue) {
            this.lastNegativeMin = negativeValue;
        }
   }
   virtual void init()
   {
        if (this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), 0)] == null) {
            if (this.lastMin < this.POSITIVE_MAX || this.lastNegativeMin < this.NEGATIVE_MAX) {
                { int index; for (index = this.POSITIVE_MAX - 1; index >= this.lastMin; index--) {
                    this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), index + this.NEGATIVE_MAX)] = (Long { }).jinit_Long_1(index);
                } }
                { int index; for (index = this.NEGATIVE_MAX - 1; index >= this.lastNegativeMin; index--) {
                    this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), index)] = (Long { }).jinit_Long_1(-index);
                } }
                this.lastMin = this.POSITIVE_MAX;
                this.lastNegativeMin = this.NEGATIVE_MAX;
            }
        }
   }
   SmallLongFactory jinit_SmallLongFactory_0()
   {
      jinit_JObject_0();
      jfields_SmallLongFactory();
      {
      }
      return this;
   }
   virtual Long getInstanceNoThrow(int64 index)
   {
        if (index + ((int64) this.NEGATIVE_MAX) > ((int64) (JR_len(this.INTEGER_ARRAY) - 1))) {
            return this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), -1 + this.NEGATIVE_MAX)];
        }
        return this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), (((int) index)) + this.NEGATIVE_MAX)];
   }
   virtual JString getString(int index)
   {
      Long jtemp1;
        int i;
        i = index + this.NEGATIVE_MAX;
        if (this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), i)] == null) {
            jtemp1 = this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), i)];
            this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), i)] = jtemp1.toString();
        }
        return this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), i)];
   }
};

SmallLongFactory SmallLongFactory_instance;

void SmallLongFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SmallLongFactory_instance = (SmallLongFactory { }).jinit_SmallLongFactory_0();
}

SmallLongFactory SmallLongFactory_getInstance()
{
        return (SmallLongFactory_jclinit(), SmallLongFactory_instance);
}


