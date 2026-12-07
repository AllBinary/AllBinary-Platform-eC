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
import "BasicAI"
import "Canvas"
import "DisplayInfoSingleton"
import "TimeDelayHelper"
import "SecondaryPlayerQueueFactory"
import "PlayerQueue"
import "Sound"
import "SmallIntegerSingletonFactory"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"
import "MyRandomFactory"
import "AllBinaryGameLayerManager"
import "AllBinaryLayerManager"

public class HorizontalScreenPatrolAI : BasicAI
{
public:
   int keyDirection;
   DisplayInfoSingleton displayInfoSingleton;
   int firingX;
   int firedIndex;
   int MAX_FIRE;
   TimeDelayHelper timeDelayHelper;
   PlayerQueue secondaryPlayerQueue;
   Sound sound;

   void jfields_HorizontalScreenPatrolAI()
   {
    this.keyDirection = (Canvas_jclinit(), Canvas_LEFT);
    this.displayInfoSingleton = DisplayInfoSingleton_getInstance();
    this.firingX = this.displayInfoSingleton.getLastHalfWidth();
    this.firedIndex = 0;
    this.MAX_FIRE = 28;
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(240);
    this.secondaryPlayerQueue = SecondaryPlayerQueueFactory_getInstance();
   }
   HorizontalScreenPatrolAI jinit_HorizontalScreenPatrolAI_3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        jfields_HorizontalScreenPatrolAI();
        this.sound = ((Sound)(hashtable.get_((HorizontalScreenPatrolAI_jclinit(), HorizontalScreenPatrolAI_SOUND))));
        if (this.sound == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Sound Provided!!")));
        }
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
      MyRandomFactory jtemp2;
      MyRandomFactory jtemp3;
      GameInfo jtemp4;
        BasicAI::processKeyAI(this.keyDirection);
        if (this.timeDelayHelper.isTimeTNT()) {
            AllBinaryLayer layerInterface;
            int currentOwnerLayerX;
            layerInterface = this.getOwnerLayerInterface();
            currentOwnerLayerX = layerInterface.getXP();
            if (currentOwnerLayerX < -layerInterface.getWidth()) {
                int y;
                jtemp2 = MyRandomFactory_getInstance();
                y = jtemp2.getAbsoluteNextIntAllowZero(50);
                layerInterface.setPosition(this.displayInfoSingleton.getLastWidth() + layerInterface.getWidth() + 50, y, layerInterface.getZP());
                this.firedIndex = 0;
                jtemp3 = MyRandomFactory_getInstance();
                this.firingX = this.displayInfoSingleton.getLastHalfWidth() + jtemp3.getNextInt(this.displayInfoSingleton.getLastHalfWidth());
                this.secondaryPlayerQueue.add(this.sound);
            }
            if (currentOwnerLayerX < this.firingX && currentOwnerLayerX > -layerInterface.getWidth()) {
                AllBinaryGameLayerManager gameLayerManager;
                int FIRE;
                BasicAI::processKeyAI((Canvas_jclinit(), Canvas_KEY_NUM1));
                gameLayerManager = ((AllBinaryGameLayerManager)(allBinaryLayerManager));
                jtemp4 = gameLayerManager.getGameInfo();
                FIRE = (jtemp4.getCurrentLevel() + 12) >> 2;
                if (FIRE > this.MAX_FIRE) {
                    FIRE = this.MAX_FIRE;
                }
                if (this.firedIndex > FIRE) {
                    this.firedIndex = 0;
                    this.firingX = Integer_MIN_VALUE;
                }
                this.firedIndex++;
            }
        }
   }
   virtual void nextDirection()
   {
   }
};

Integer HorizontalScreenPatrolAI_SOUND;

void HorizontalScreenPatrolAI_jclinit()
{
   static bool jdone = false;
      SmallIntegerSingletonFactory jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = SmallIntegerSingletonFactory_getInstance();
    
   HorizontalScreenPatrolAI_SOUND = jtemp1.getAt(433);
}


