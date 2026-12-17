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
import "HashtableUtil"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"
import "AllBinaryLayerManager"

public class KeyPressesAI : BasicAI
{
public:
   bool on;
   Integer * keys;

   void jfields_KeyPressesAI()
   {
    this.on = true;
   }
   KeyPressesAI jinit_KeyPressesAI_3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      HashtableUtil jtemp1;
      {
        JObject * objectArray;
        int size;
        jinit_BasicAI_2(ownerLayerInterface, gameInput);
        jfields_KeyPressesAI();
        this.keys = ((Integer *) JR_newArray(sizeof(Integer), hashtable.size()));
        jtemp1 = HashtableUtil_getInstance();
        objectArray = (void *)(jtemp1.getKeysAsArray(hashtable));
        size = JR_len(objectArray);
        { int index; for (index = 0; index < size; index++) {
            this.keys[JR_index((void *)(this.keys), index)] = ((Integer)(hashtable.get_(((JObject)(objectArray[JR_index((void *)(objectArray), index)])))));
        } }
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
      Integer jtemp2;
        if (this.on) {
            { int index; for (index = 0; index < JR_len(this.keys); index++) {
                jtemp2 = this.keys[JR_index((void *)(this.keys), index)];
                BasicAI::processKeyAI(jtemp2.intValue());
            } }
        }
   }
   virtual void toggle()
   {
        if (this.isOn()) {
            this.setOn(false);
        } else {
            this.setOn(true);
        }
   }
   virtual void disable()
   {
        this.setOn(false);
   }
   virtual void enable()
   {
        this.setOn(true);
   }
   void setOn(bool on)
   {
        this.on = on;
   }
   virtual bool isOn()
   {
        return this.on;
   }
};


void KeyPressesAI_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


