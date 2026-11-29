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
// package org.allbinary.ai
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ArtificialIntelligenceInterface"
import "AllBinaryLayerManager"

public class ArtificialIntelligence : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ArtificialIntelligenceInterface") || !strcmp(jname, "IdentifierInterface") || JObject::jimplements(jname);
   }
   ArtificialIntelligence jinit_ArtificialIntelligence_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void processAI(AllBinaryLayerManager layerManager)
   {
   }
   virtual int getId()
   {
        return 1;
   }
};

int ArtificialIntelligence_AI_ID = 2;
ArtificialIntelligence ArtificialIntelligence_instance;

void ArtificialIntelligence_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ArtificialIntelligence_instance = (ArtificialIntelligence { }).jinit_ArtificialIntelligence_0();
}

ArtificialIntelligence ArtificialIntelligence_getInstance()
{
        return (ArtificialIntelligence_jclinit(), ArtificialIntelligence_instance);
}


