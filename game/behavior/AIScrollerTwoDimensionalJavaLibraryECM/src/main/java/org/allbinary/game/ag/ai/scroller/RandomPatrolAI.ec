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
// package org.allbinary.game.ag.ai.scroller
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasePatrolAI"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"
import "MyRandomFactory"
import "Canvas"
import "AllBinaryLayerManager"

public class RandomPatrolAI : BasePatrolAI
{
public:
   bool changedDirection;

   void jfields_RandomPatrolAI()
   {
    this.changedDirection = true;
   }
   RandomPatrolAI jinit_RandomPatrolAI_3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_BasePatrolAI_3(hashtable, ownerLayerInterface, gameInput);
        jfields_RandomPatrolAI();
        this.updateRandomDistance();
      }
      return this;
   }
   void updateRandomDistance()
   {
      MyRandomFactory jtemp1;
        jtemp1 = MyRandomFactory_getInstance();
        this.currentDistance = jtemp1.getAbsoluteNextInt(this.maxDistance.intValue());
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
        BasePatrolAI::update();
        BasePatrolAI::processKeyAI(this.keyDirection);
        if (this.changedDirection) {
            BasePatrolAI::processKeyAI((Canvas_jclinit(), Canvas_KEY_NUM1));
            this.updateRandomDistance();
            this.changedDirection = false;
        }
   }
   virtual void nextDirection()
   {
        BasePatrolAI::nextDirection();
        this.changedDirection = true;
   }
};


void RandomPatrolAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


