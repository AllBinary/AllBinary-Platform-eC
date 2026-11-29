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
// package org.allbinary.game.ag.ai
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SmallIntegerSingletonFactory"
import "TimeDelayHelper"
import "StdUtil"
import "ABHashtable"

public class InputProbability : JObject
{
public:
   Integer * * likelyhoodIntegerArray;
   Integer * repeatLikelyhoodIntegerArray;
   int max;
   TimeDelayHelper timeDelayHelper;
   InputProbability jinit_InputProbability_4(Integer * * likelyhoodIntegerArray, Integer * repeatLikelyhoodIntegerArray, int max, TimeDelayHelper timeDelayHelper)
   {
      jinit_JObject_0();
      {
        this.likelyhoodIntegerArray = likelyhoodIntegerArray;
        this.repeatLikelyhoodIntegerArray = repeatLikelyhoodIntegerArray;
        this.max = max;
        this.timeDelayHelper = timeDelayHelper;
      }
      return this;
   }
   virtual Integer * * getLikelyhoodIntegerArray()
   {
        return this.likelyhoodIntegerArray;
   }
   virtual Integer * getRepeatLikelyhoodIntegerArray()
   {
        return this.repeatLikelyhoodIntegerArray;
   }
   virtual int getMax()
   {
        return this.max;
   }
   virtual TimeDelayHelper getTimeDelayHelper()
   {
        return this.timeDelayHelper;
   }
   virtual ABHashtable toHashtable()
   {
      StdUtil jtemp2;
        ABHashtable hashtable;
        jtemp2 = StdUtil_getInstance();
        hashtable = jtemp2.createHashtable();
        hashtable.put_2_ObjectObject((InputProbability_jclinit(), InputProbability_INPUT_PROBABILITY), this);
        return hashtable;
   }
};

Integer InputProbability_INPUT_PROBABILITY;

void InputProbability_jclinit()
{
   static bool jdone = false;
      SmallIntegerSingletonFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = SmallIntegerSingletonFactory_getInstance();
    
   InputProbability_INPUT_PROBABILITY = jtemp1.getAt(0);
}


