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
// package org.allbinary.game.ag.ai.tactical
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicAI"
import "InputProbability"
import "Visitor"
import "Canvas"
import "AllBinaryLayer"
import "GameInput"
import "MyRandomFactory"
import "GameTickTimeDelayHelperFactory"
import "AllBinaryLayerManager"

public class BasicRandomAI : BasicAI
{
public:
   int i_random;
   InputProbability inputProbability;
   Visitor visitor;
   int * keyArray;
   MyRandomFactory myRandomFactory;

   void jfields_BasicRandomAI()
   {
    this.i_random = 0;
    this.keyArray = ((int *) JR_arrayOfInt(sizeof(int), 7, (Canvas_jclinit(), Canvas_UP), (Canvas_jclinit(), Canvas_DOWN), (Canvas_jclinit(), Canvas_LEFT), (Canvas_jclinit(), Canvas_RIGHT), (Canvas_jclinit(), Canvas_KEY_NUM1), (Canvas_jclinit(), Canvas_KEY_NUM7), (Canvas_jclinit(), Canvas_KEY_NUM9)));
    this.myRandomFactory = MyRandomFactory_getInstance();
   }
   BasicRandomAI jinit_BasicRandomAI_4(AllBinaryLayer ownerLayerInterface, GameInput gameInput, InputProbability inputProbability, Visitor visitor)
   {
      {
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        jfields_BasicRandomAI();
        this.inputProbability = inputProbability;
        this.visitor = visitor;
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
      TimeDelayHelper jtemp1;
      GameTickTimeDelayHelper jtemp2;
      Integer jtemp3;
      Integer jtemp4;
      Integer jtemp5;
        jtemp2 = GameTickTimeDelayHelperFactory_getInstance();
        jtemp1 = this.inputProbability.getTimeDelayHelper();
        if (jtemp1.isTime(jtemp2.startTime)) {
            bool repeat;
            Integer * repeatLikelyhoodIntegerArray;
            this.i_random = this.myRandomFactory.getAbsoluteNextInt(this.inputProbability.getMax());
            repeat = false;
            repeatLikelyhoodIntegerArray = (void *)(this.inputProbability.getRepeatLikelyhoodIntegerArray());
            jtemp3 = repeatLikelyhoodIntegerArray[JR_index((void *)(repeatLikelyhoodIntegerArray), this.getLastKey())];
            if (this.getLastKey() != -1 && jtemp3.intValue() >= this.i_random) {
                repeat = 1;
            }
            if (!repeat) {
                Integer * * likelyhoodIntegerArray;
                int size;
                Integer * likelyhoodIntegerKeyArray;
                likelyhoodIntegerArray = (void *)(this.inputProbability.getLikelyhoodIntegerArray());
                this.i_random = this.myRandomFactory.getAbsoluteNextInt(this.inputProbability.getMax());
                size = JR_len(this.keyArray);
                likelyhoodIntegerKeyArray = null;
                { int index; for (index = 0; index < size; index++) {
                    int key;
                    key = this.keyArray[JR_index((void *)(this.keyArray), index)];
                    likelyhoodIntegerKeyArray = likelyhoodIntegerArray[JR_index((void *)(likelyhoodIntegerArray), key)];
                    if (JR_len(likelyhoodIntegerArray) >= key && likelyhoodIntegerKeyArray[JR_index((void *)(likelyhoodIntegerKeyArray), 0)] != null) {
                        jtemp4 = likelyhoodIntegerKeyArray[JR_index((void *)(likelyhoodIntegerKeyArray), 0)];
                        jtemp5 = likelyhoodIntegerKeyArray[JR_index((void *)(likelyhoodIntegerKeyArray), 1)];
                        if (this.i_random >= jtemp4.intValue() && this.i_random < jtemp5.intValue()) {
                            this.setLastKey(key);
                            break;
                        }
                    }
                } }
            }
            this.visitor.visit(this);
        }
   }
};


void BasicRandomAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


