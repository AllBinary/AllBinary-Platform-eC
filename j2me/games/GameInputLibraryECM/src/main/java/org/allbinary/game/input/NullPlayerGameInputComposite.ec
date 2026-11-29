/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
import "PlayerGameInputCompositeInterface"
import "StringUtil"
import "AllBinaryLayerManager"
import "NoPlayerGameInput"
import "PlayerGameInput"

public class NullPlayerGameInputComposite : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PlayerGameInputCompositeInterface") || !strcmp(jname, "GameInputInterface") || !strcmp(jname, "NamedInterface") || JObject::jimplements(jname);
   }

   NullPlayerGameInputComposite jinit_NullPlayerGameInputComposite_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual JString getName()
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.EMPTY_STRING;
   }
   virtual void processInput(AllBinaryLayerManager layerManager)
   {
   }
   virtual void initInputProcessors()
   {
   }
   virtual PlayerGameInput getPlayerGameInput()
   {
        return NoPlayerGameInput_getInstance();
   }
};

NullPlayerGameInputComposite NullPlayerGameInputComposite_NULL_PLAYER_GAME_INPUT_COMPOSITE;

void NullPlayerGameInputComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullPlayerGameInputComposite_NULL_PLAYER_GAME_INPUT_COMPOSITE = (NullPlayerGameInputComposite { }).jinit_NullPlayerGameInputComposite_0();
}


