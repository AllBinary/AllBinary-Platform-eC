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
import "Canvas"
import "SmallIntegerSingletonFactory"
import "InputProbability"
import "NoTimeDelayHelper"
import "ABHashtable"

public class BasicProbabilityAIDataFactory : JObject
{
public:

   BasicProbabilityAIDataFactory jinit_BasicProbabilityAIDataFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual ABHashtable getInstance()
   {
        Integer * * likelyhoodIntegerArray;
        SmallIntegerSingletonFactory smallIntegerSingletonFactory;
        Integer * repeatLikelyhoodIntegerArray;
        InputProbability inputProbability;
        likelyhoodIntegerArray = ((Integer * *) JR_newArray2(sizeof(Integer), 2, (Canvas_jclinit(), Canvas_KEY_NUM9) + 1, 2));
        smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_UP))][0] = smallIntegerSingletonFactory.getAt(0);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_UP))][1] = smallIntegerSingletonFactory.getAt(10);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_DOWN))][0] = smallIntegerSingletonFactory.getAt(10);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_DOWN))][1] = smallIntegerSingletonFactory.getAt(14);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_LEFT))][0] = smallIntegerSingletonFactory.getAt(14);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_LEFT))][1] = smallIntegerSingletonFactory.getAt(18);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_RIGHT))][0] = smallIntegerSingletonFactory.getAt(18);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_RIGHT))][1] = smallIntegerSingletonFactory.getAt(22);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_KEY_NUM7))][0] = smallIntegerSingletonFactory.getAt(22);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_KEY_NUM7))][1] = smallIntegerSingletonFactory.getAt(26);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_KEY_NUM9))][0] = smallIntegerSingletonFactory.getAt(26);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_KEY_NUM9))][1] = smallIntegerSingletonFactory.getAt(30);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_KEY_NUM1))][0] = smallIntegerSingletonFactory.getAt(30);
        likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), (Canvas_jclinit(), Canvas_KEY_NUM1))][1] = smallIntegerSingletonFactory.getAt(40);
        repeatLikelyhoodIntegerArray = ((Integer *) JR_newArray(sizeof(Integer), (Canvas_jclinit(), Canvas_KEY_NUM9) + 1));
        repeatLikelyhoodIntegerArray[JR_index((void *)(repeatLikelyhoodIntegerArray), (Canvas_jclinit(), Canvas_UP))] = smallIntegerSingletonFactory.getAt(0);
        repeatLikelyhoodIntegerArray[JR_index((void *)(repeatLikelyhoodIntegerArray), (Canvas_jclinit(), Canvas_DOWN))] = smallIntegerSingletonFactory.getAt(0);
        repeatLikelyhoodIntegerArray[JR_index((void *)(repeatLikelyhoodIntegerArray), (Canvas_jclinit(), Canvas_LEFT))] = smallIntegerSingletonFactory.getAt(0);
        repeatLikelyhoodIntegerArray[JR_index((void *)(repeatLikelyhoodIntegerArray), (Canvas_jclinit(), Canvas_RIGHT))] = smallIntegerSingletonFactory.getAt(0);
        repeatLikelyhoodIntegerArray[JR_index((void *)(repeatLikelyhoodIntegerArray), (Canvas_jclinit(), Canvas_KEY_NUM7))] = smallIntegerSingletonFactory.getAt(0);
        repeatLikelyhoodIntegerArray[JR_index((void *)(repeatLikelyhoodIntegerArray), (Canvas_jclinit(), Canvas_KEY_NUM9))] = smallIntegerSingletonFactory.getAt(0);
        repeatLikelyhoodIntegerArray[JR_index((void *)(repeatLikelyhoodIntegerArray), (Canvas_jclinit(), Canvas_KEY_NUM1))] = smallIntegerSingletonFactory.getAt(10);
        inputProbability = (InputProbability { }).jinit_InputProbability_4((void *)(likelyhoodIntegerArray), (void *)(repeatLikelyhoodIntegerArray), 42, (NoTimeDelayHelper_jclinit(), NoTimeDelayHelper_SINGLETON));
        return inputProbability.toHashtable();
   }
};


void BasicProbabilityAIDataFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


