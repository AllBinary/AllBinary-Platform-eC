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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PersistentInputMapping"
import "GamePersistanceStrings"
import "PCKeyFactory"
import "TouchMotionGestureFactory"
import "TrackballMotionGestureFactory"
import "BasicTouchInputFactory"
import "AbeClientInformationInterface"
import "Input"

public class PCGameInputMapping : PersistentInputMapping
{
public:
   PCGameInputMapping jinit_PCGameInputMapping_0()
   {
      GamePersistanceStrings jtemp1;
      {
        jtemp1 = GamePersistanceStrings_getInstance();
        jinit_PersistentInputMapping_1(jtemp1.SAVED_INPUT_CONFIGURATION_RECORD_ID);
      }
      return this;
   }
   virtual void init(JObject abeClientInformation)
   {
      InputToGameKeyMapping jtemp2;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        PCKeyFactory_getInstance();
        TouchMotionGestureFactory_getInstance();
        TrackballMotionGestureFactory_getInstance();
        BasicTouchInputFactory_getInstance();
        PersistentInputMapping::init(abeClientInformation);
        if (this.getTotalMapped() == 0 || this.isDefaultNew()) {
            jtemp2 = this.getInputMapping();
            jtemp2.addMapping(this.getDefault());
            this.save(abeClientInformation);
        }
   }
   virtual bool isDelete(Input input)
   {
      PCKeyFactory jtemp3;
        jtemp3 = PCKeyFactory_getInstance();
        if (input == jtemp3.DEL) {
            return true;
        } else {
            return false;
        }
   }
   virtual bool isSystemInput(Input input)
   {
        return false;
   }
};


void PCGameInputMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


