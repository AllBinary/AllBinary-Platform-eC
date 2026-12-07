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
import "J2MEKeyFactory"
import "AbeClientInformationInterface"
import "GameKeyFactory"
import "Input"

public class J2MEGameInputMapping : PersistentInputMapping
{
public:
   J2MEGameInputMapping jinit_J2MEGameInputMapping_0()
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
      J2MEKeyFactory jtemp2;
      InputToGameKeyMapping jtemp3;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        jtemp2 = J2MEKeyFactory_getInstance();
        jtemp2.init();
        PersistentInputMapping::init(abeClientInformation);
        if (this.getTotalMapped() == 0 || this.isDefaultNew()) {
            jtemp3 = this.getInputMapping();
            jtemp3.addMapping(this.getDefault());
            this.save(abeClientInformation);
        }
   }
   virtual bool isDelete(Input input)
   {
      GameKeyFactory jtemp4;
        jtemp4 = GameKeyFactory_getInstance();
        if (input == jtemp4.GAME_D) {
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


void J2MEGameInputMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


