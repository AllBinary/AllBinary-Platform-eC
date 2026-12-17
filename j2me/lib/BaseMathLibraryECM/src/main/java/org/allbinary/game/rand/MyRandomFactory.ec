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
// package org.allbinary.game.rand
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MathUtil"
import "Random"
import "StringMaker"
import "CommonSeps"

//Do not use in client code for money related things.
public class MyRandomFactory : JObject
{
public:
   MathUtil mathUtil;
   Random rand;

   void jfields_MyRandomFactory()
   {
    this.mathUtil = MathUtil_getInstance();
   }
   MyRandomFactory jinit_MyRandomFactory_0()
   {
      jinit_JObject_0();
      jfields_MyRandomFactory();
      {
        this.rand = (Random { }).jinit_Random_1(JR_currentTimeMillis());
      }
      return this;
   }
   virtual void setSeed(int64 seed)
   {
        this.rand = (Random { }).jinit_Random_1(seed);
   }
   virtual int getNextInt(int range)
   {
        int div;
        div = (Integer_MAX_VALUE / range) + 1;
        return (this.rand.nextInt() / div);
   }
   virtual int getAbsoluteNextInt(int range)
   {
        return this.mathUtil.abs(this.getNextInt(range));
   }
   virtual int getAbsoluteNextIntAllowZero(int range)
   {
        if (range == 0) {
            return 0;
        } else {
            return this.mathUtil.abs(this.getNextInt(range));
        }
   }
   virtual void shuffle(int * intArray)
   {
        this.shuffleTotal((void *)(intArray), JR_len(intArray) * 7);
   }
   virtual void shuffleTotal(int * intArray, int shuffleTotal)
   {
        int size;
        int randomIndex;
        int randomIndex2;
        int value;
        size = JR_len(intArray);
        randomIndex = 0;
        randomIndex2 = 0;
        value = 0;
        { int index; for (index = 0; index < shuffleTotal; index++) {
            randomIndex = this.getAbsoluteNextIntAllowZero(size);
            randomIndex2 = this.getAbsoluteNextIntAllowZero(size);
            value = intArray[JR_index((void *)(intArray), randomIndex)];
            intArray[JR_index((void *)(intArray), randomIndex)] = intArray[JR_index((void *)(intArray), randomIndex2)];
            intArray[JR_index((void *)(intArray), randomIndex2)] = value;
        } }
   }
   virtual void shuffle2(int * intArray, int * intArray2)
   {
        this.shuffle2Total((void *)(intArray), (void *)(intArray2), JR_len(intArray) * 7);
   }
   virtual void shuffle2Total(int * intArray, int * intArray2, int shuffleTotal)
   {
        int size;
        int randomIndex;
        int randomIndex2;
        int value;
        int value2;
        size = JR_len(intArray);
        randomIndex = 0;
        randomIndex2 = 0;
        value = 0;
        value2 = 0;
        { int index; for (index = 0; index < shuffleTotal; index++) {
            randomIndex = this.getAbsoluteNextIntAllowZero(size);
            randomIndex2 = this.getAbsoluteNextIntAllowZero(size);
            value = intArray[JR_index((void *)(intArray), randomIndex)];
            value2 = intArray2[JR_index((void *)(intArray2), randomIndex)];
            intArray[JR_index((void *)(intArray), randomIndex)] = intArray[JR_index((void *)(intArray), randomIndex2)];
            intArray[JR_index((void *)(intArray), randomIndex2)] = value;
            intArray2[JR_index((void *)(intArray2), randomIndex)] = intArray2[JR_index((void *)(intArray2), randomIndex2)];
            intArray2[JR_index((void *)(intArray2), randomIndex2)] = value2;
        } }
   }
};

MyRandomFactory MyRandomFactory_instance;

void MyRandomFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MyRandomFactory_instance = (MyRandomFactory { }).jinit_MyRandomFactory_0();
}

MyRandomFactory MyRandomFactory_getInstance()
{
        return (MyRandomFactory_jclinit(), MyRandomFactory_instance);
}

void MyRandomFactory_main_(JString * args)
{
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        MyRandomFactory randomFactory;
        StringMaker stringBuilder;
        CommonSeps commonSeps;
        int size2;
        int * intArray;
        int * intArray2;
        int size;
        bool found;
        randomFactory = MyRandomFactory_getInstance();
        stringBuilder = (StringMaker { }).jinit_StringMaker_0();
        commonSeps = CommonSeps_getInstance();
        size2 = 100;
        { int index; for (index = 0; index < size2; index++) {
            jtemp1 = stringBuilder.appendint(randomFactory.getAbsoluteNextInt(3));
            jtemp1.append(commonSeps.COMMA);
        } }
        JR_println(JR_ofString(stringBuilder.toString()));
        stringBuilder.delete_(0, stringBuilder.length());
        intArray = ((int *) JR_newArray(sizeof(int), 52));
        intArray2 = ((int *) JR_newArray(sizeof(int), 52));
        size = JR_len(intArray);
        { int index; for (index = 0; index < size; index++) {
            intArray[JR_index((void *)(intArray), index)] = index;
            intArray2[JR_index((void *)(intArray2), index)] = index;
        } }
        randomFactory.shuffle2((void *)(intArray), (void *)(intArray2));
        { int index; for (index = 0; index < size; index++) {
            jtemp2 = stringBuilder.appendint(intArray[JR_index((void *)(intArray), index)]);
            jtemp2.append(commonSeps.COMMA);
        } }
        JR_println(JR_ofString(stringBuilder.toString()));
        stringBuilder.delete_(0, stringBuilder.length());
        { int index; for (index = 0; index < size; index++) {
            jtemp3 = stringBuilder.appendint(intArray2[JR_index((void *)(intArray2), index)]);
            jtemp3.append(commonSeps.COMMA);
        } }
        JR_println(JR_ofString(stringBuilder.toString()));
        found = false;
        { int index; for (index = 0; index < size; index++) {
            found = 0;
            { int index2; for (index2 = 0; index2 < size; index2++) {
                if (intArray[JR_index((void *)(intArray), index2)] == index) {
                    found = 1;
                }
            } }
            if (!found) {
                JR_throw((RuntimeException { }).jinit_RuntimeException_0());
            }
        } }
}


