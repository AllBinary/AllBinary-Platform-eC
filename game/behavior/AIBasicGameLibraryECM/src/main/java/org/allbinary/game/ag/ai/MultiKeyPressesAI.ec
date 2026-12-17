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
import "KeyPressesAI"
import "TimeDelayHelper"
import "GameTickTimeDelayHelperFactory"
import "GameTickTimeDelayHelper"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"
import "AllBinaryLayerManager"

public class MultiKeyPressesAI : KeyPressesAI
{
public:
   TimeDelayHelper toggleTimeHelper;
   GameTickTimeDelayHelper gameTickTimeDelayHelper;

   void jfields_MultiKeyPressesAI()
   {
    this.toggleTimeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(600);
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
   }
   MultiKeyPressesAI jinit_MultiKeyPressesAI_3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      {
        jinit_KeyPressesAI_3(hashtable, ownerLayerInterface, gameInput);
        jfields_MultiKeyPressesAI();
        this.update();
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
   }
   void update()
   {
      Integer jtemp1;
      Integer jtemp2;
        GameInput gameInput;
        Integer * keys;
        int size;
        gameInput = this.getGameInput();
        keys = this.keys;
        size = JR_len(keys);
        if (this.isOn()) {
            { int index; for (index = 0; index < size; index++) {
                int key;
                jtemp2 = keys[JR_index((void *)(keys), index)];
                key = jtemp2.intValue();
                if (key != -1) {
                    gameInput.add(this.gameKeyEventFactory.getInstanceForKey(this, key));
                }
            } }
        } else {
            { int index; for (index = 0; index < size; index++) {
                int key;
                jtemp1 = keys[JR_index((void *)(keys), index)];
                key = jtemp1.intValue();
                if (key != -1) {
                    gameInput.addForRemoval(this.gameKeyEventFactory.getInstanceForKey(this, key));
                }
            } }
        }
   }
   virtual void toggle()
   {
        if (this.toggleTimeHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            KeyPressesAI::toggle();
            this.update();
        }
   }
   virtual void disable()
   {
        if (this.toggleTimeHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            KeyPressesAI::disable();
            this.update();
        }
   }
   virtual void enable()
   {
        if (this.toggleTimeHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
            KeyPressesAI::enable();
            this.update();
        }
   }
};


void MultiKeyPressesAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


