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
// package org.allbinary.game.ai
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ArtificialIntelligence"
import "GameKeyEventSourceInterface"
import "SmallIntegerSingletonFactory"
import "LogUtil"
import "CommonStrings"
import "GameKeyEventFactory"
import "AllBinaryLayer"
import "GameInput"
import "AllBinaryLayerManager"
import "StringMaker"
import "CommonSeps"
import "CanvasUtil"

public class BasicAI : ArtificialIntelligence
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   GameKeyEventFactory gameKeyEventFactory;
   AllBinaryLayer ownerLayerInterface;
   GameInput gameInput;
   int lastKey;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GameKeyEventSourceInterface") || ArtificialIntelligence::jimplements(jname);
   }

   void jfields_BasicAI()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.gameKeyEventFactory = GameKeyEventFactory_getInstance();
    this.lastKey = -1;
   }
   BasicAI jinit_BasicAI_2(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      jinit_ArtificialIntelligence_0();
      jfields_BasicAI();
      {
        this.ownerLayerInterface = ownerLayerInterface;
        this.gameInput = gameInput;
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager allBinaryLayerManager)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void processKeyAI(int key)
   {
        if (key != -1) {
            this.gameInput.add(this.gameKeyEventFactory.getInstanceForKey(this, key));
        }
   }
   virtual void setLastKey(int lastKey)
   {
        this.lastKey = lastKey;
   }
   virtual int getLastKey()
   {
        return this.lastKey;
   }
   virtual AllBinaryLayer getOwnerLayerInterface()
   {
        return this.ownerLayerInterface;
   }
   virtual GameInput getGameInput()
   {
        return this.gameInput;
   }
   virtual JString getName()
   {
        
        return JR_getClass(this).getName();
   }
   virtual JString toString()
   {
      CommonSeps jtemp4;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = CommonSeps_getInstance();
        stringBuffer.append(jtemp4.NEW_LINE);
        stringBuffer.append(this.getName());
        stringBuffer.append(JR_lit(" LastKey: "));
        stringBuffer.append(CanvasUtil_getKeyName(this.getLastKey()));
        return stringBuffer.toString();
   }
   virtual int getSourceId()
   {
        return 1;
   }
};

Integer BasicAI_AI_VISITOR;
Integer BasicAI_ID;

void BasicAI_jclinit()
{
   static bool jdone = false;
      SmallIntegerSingletonFactory jtemp1;
      SmallIntegerSingletonFactory jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp1 = SmallIntegerSingletonFactory_getInstance();
    
   BasicAI_AI_VISITOR = jtemp1.getAt(2);
   jtemp2 = SmallIntegerSingletonFactory_getInstance();
    
   BasicAI_ID = jtemp2.getAt(1);
}


