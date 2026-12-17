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
import "BasicAI"
import "AllBinaryLayer"
import "GameInput"
import "Canvas"
import "AllBinaryLayerManager"

public class SpinnerAI : BasicAI
{
public:
   bool isEven;
   int * direction;
   SpinnerAI jinit_SpinnerAI_3(int * direction, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        this.direction = direction;
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
        if (this.isEven) {
            BasicAI::processKeyAI(this.direction[JR_index((void *)(this.direction), 0)]);
            this.isEven = 0;
        } else {
            BasicAI::processKeyAI((Canvas_jclinit(), Canvas_KEY_NUM1));
            this.isEven = 1;
        }
   }
};


void SpinnerAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


