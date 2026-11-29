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
import "ArtificialIntelligenceInterfaceFactoryInterface"
import "BasicAI"
import "Visitor"
import "InputProbability"
import "BasicRandomAI"
import "ArtificialIntelligenceInterface"
import "ABHashtable"
import "AllBinaryLayer"
import "GameInput"

public class BasicRandomAIFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ArtificialIntelligenceInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   BasicRandomAIFactory jinit_BasicRandomAIFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JObject getInstance3(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
   {
        Visitor visitor;
        InputProbability inputProbability;
        visitor = ((Visitor)(hashtable.get_(((JObject)((BasicAI_jclinit(), BasicAI_AI_VISITOR))))));
        if (visitor == null) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Visitor Provided")));
        }
        inputProbability = ((InputProbability)(hashtable.get_(((JObject)((InputProbability_jclinit(), InputProbability_INPUT_PROBABILITY))))));
        return (BasicRandomAI { }).jinit_BasicRandomAI_4(ownerLayerInterface, gameInput, inputProbability, visitor);
   }
};


void BasicRandomAIFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


