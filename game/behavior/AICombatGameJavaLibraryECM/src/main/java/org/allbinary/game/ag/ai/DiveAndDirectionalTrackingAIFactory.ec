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
import "ArtificialIntelligenceInterfaceFactoryInterface"
import "BasicAI"
import "ThrustAIVisitorFactory"
import "BasicProbabilityAIDataFactory"
import "ABHashtable"
import "LastKeyAIVisitorFactory"
import "BasicRandomAIFactory"
import "ArtificialIntelligenceInterface"
import "DiveAndDirectionalTrackingAI"
import "Visitor"
import "AllBinaryLayer"
import "GameInput"

public class DiveAndDirectionalTrackingAIFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ArtificialIntelligenceInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   DiveAndDirectionalTrackingAIFactory jinit_DiveAndDirectionalTrackingAIFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getInstance3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
      BasicProbabilityAIDataFactory jtemp1;
      BasicRandomAIFactory jtemp2;
        JObject visitorCanBeNull;
        ABHashtable hashtable2;
        JObject artificialIntelligenceInterface;
        visitorCanBeNull = hashtable.get_(((JObject)((BasicAI_jclinit(), BasicAI_AI_VISITOR))));
        if (visitorCanBeNull == null) {
            visitorCanBeNull = ThrustAIVisitorFactory_getInstance();
        }
        jtemp1 = (BasicProbabilityAIDataFactory { }).jinit_BasicProbabilityAIDataFactory_0();
        hashtable2 = jtemp1.getInstance();
        hashtable2.put_2_ObjectObject((BasicAI_jclinit(), BasicAI_AI_VISITOR), LastKeyAIVisitorFactory_getInstance());
        jtemp2 = (BasicRandomAIFactory { }).jinit_BasicRandomAIFactory_0();
        artificialIntelligenceInterface = jtemp2.getInstance3(hashtable2, ownerLayerInterface, gameInput);
        return (DiveAndDirectionalTrackingAI { }).jinit_DiveAndDirectionalTrackingAI_4(ownerLayerInterface, artificialIntelligenceInterface, gameInput, ((Visitor)(visitorCanBeNull)));
   }
};


void DiveAndDirectionalTrackingAIFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


