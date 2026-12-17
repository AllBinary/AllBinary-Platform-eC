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
import "J2MEUtil"
import "AndroidUtil"
import "LogUtil"
import "StringMaker"

public class SmallIntegerSingletonFactory : JObject
{
public:
   int NEGATIVE_MAX;
   int POSITIVE_MAX;
   Integer * INTEGER_ARRAY;
   JString * STRING_ARRAY;
   int MIN;
   int lastMin;
   int lastNegativeMin;

   void jfields_SmallIntegerSingletonFactory()
   {
    this.NEGATIVE_MAX = 500;
    this.POSITIVE_MAX = 0x2D1;
    this.INTEGER_ARRAY = ((Integer *) JR_newArray(sizeof(Integer), this.NEGATIVE_MAX + this.POSITIVE_MAX));
    this.STRING_ARRAY = ((JString *) JR_newArray(sizeof(JString), this.NEGATIVE_MAX + this.POSITIVE_MAX));
    this.MIN = 0;
    this.lastMin = 0;
    this.lastNegativeMin = 0;
   }
   virtual int getMin()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        int minAllowed;
        minAllowed = this.getMinAllowed();
        if (this.MIN <= minAllowed) {
            if (J2MEUtil_isJ2ME()) {
            } else if (AndroidUtil_isAndroid()) {
                LogUtil logUtil;
                logUtil = LogUtil_getInstance();
                jtemp6 = (StringMaker { }).jinit_StringMaker_0();
                jtemp5 = jtemp6.append(JR_lit("Android InputFactory was initialized before GameMidlet: "));
                jtemp4 = jtemp5.appendint(this.MIN);
                logUtil.putF(jtemp4.toString(), this, JR_lit("getMin"));
                this.initWithRange(0x291, 6);
            } else {
                LogUtil logUtil;
                logUtil = LogUtil_getInstance();
                jtemp3 = (StringMaker { }).jinit_StringMaker_0();
                jtemp2 = jtemp3.append(JR_lit("InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: "));
                jtemp1 = jtemp2.appendint(this.MIN);
                logUtil.putF(jtemp1.toString(), this, JR_lit("getMin"));
                this.initWithRange(0x2D0, 6);
            }
        }
        if (this.MIN <= minAllowed) {
            LogUtil logUtil;
            logUtil = LogUtil_getInstance();
            logUtil.put(JR_lit("This means you loaded the InputFactory before determining the platform input size requirements."), this, JR_lit("getMin"), (Exception { }).jinit_Exception_0());
        }
        return this.MIN;
   }
   int getMinAllowed()
   {
        if (J2MEUtil_isJ2ME()) {
            return 0;
        } else {
            if (AndroidUtil_isAndroid()) {
                return 0x101;
            } else {
                return 23;
            }
        }
   }
   virtual void initWithRange(int value, int negativeValue)
   {
        { int index; for (index = value - 1; index >= this.lastMin; index--) {
            this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), index + this.NEGATIVE_MAX)] = (Integer { }).jinit_Integer_1(index);
        } }
        { int index; for (index = negativeValue - 1; index >= this.lastNegativeMin; index--) {
            this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), index)] = (Integer { }).jinit_Integer_1(-index);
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
        if (this.lastMin < this.POSITIVE_MAX || this.lastNegativeMin < this.NEGATIVE_MAX) {
            { int index; for (index = this.POSITIVE_MAX - 1; index >= this.lastMin; index--) {
                this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), index + this.NEGATIVE_MAX)] = (Integer { }).jinit_Integer_1(index);
            } }
            { int index; for (index = this.NEGATIVE_MAX - 1; index >= this.lastNegativeMin; index--) {
                this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), index)] = (Integer { }).jinit_Integer_1(-index);
            } }
            this.lastMin = this.POSITIVE_MAX;
            this.MIN = this.lastMin;
            this.lastNegativeMin = this.NEGATIVE_MAX;
        }
   }
   SmallIntegerSingletonFactory jinit_SmallIntegerSingletonFactory_0()
   {
      jinit_JObject_0();
      jfields_SmallIntegerSingletonFactory();
      {
        this.initWithRange(23, 0);
      }
      return this;
   }
   virtual Integer getAt(int index)
   {
        return this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), index + this.NEGATIVE_MAX)];
   }
   virtual Integer getAtNoThrow(int index)
   {
        if (index + this.NEGATIVE_MAX > JR_len(this.INTEGER_ARRAY) - 1) {
            return this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), -1 + this.NEGATIVE_MAX)];
        }
        return this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), index + this.NEGATIVE_MAX)];
   }
   virtual Integer createInstance(int index)
   {
        Integer integer;
        integer = this.getAt(index);
        if (integer == null) {
            integer = (Integer { }).jinit_Integer_1(index);
        }
        return integer;
   }
   virtual JString getString(int index)
   {
      Integer jtemp7;
        int i;
        i = index + this.NEGATIVE_MAX;
        if (this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), i)] == null) {
            jtemp7 = this.INTEGER_ARRAY[JR_index((void *)(this.INTEGER_ARRAY), i)];
            this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), i)] = jtemp7.toString();
        }
        return this.STRING_ARRAY[JR_index((void *)(this.STRING_ARRAY), i)];
   }
};

SmallIntegerSingletonFactory SmallIntegerSingletonFactory_instance;

void SmallIntegerSingletonFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SmallIntegerSingletonFactory_instance = (SmallIntegerSingletonFactory { }).jinit_SmallIntegerSingletonFactory_0();
}

SmallIntegerSingletonFactory SmallIntegerSingletonFactory_getInstance()
{
        return (SmallIntegerSingletonFactory_jclinit(), SmallIntegerSingletonFactory_instance);
}


