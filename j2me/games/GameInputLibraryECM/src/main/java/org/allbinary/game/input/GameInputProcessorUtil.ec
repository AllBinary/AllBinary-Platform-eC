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
import "GameInputProcessor"
import "InputFactory"

public class GameInputProcessorUtil : JObject
{
public:

   GameInputProcessorUtil jinit_GameInputProcessorUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void GameInputProcessorUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void GameInputProcessorUtil_init(GameInputProcessor * inputProcessorArray)
{
      InputFactory jtemp1;
        GameInputProcessor noInputProcessor;
        int total;
        noInputProcessor = GameInputProcessor_getInstance();
        jtemp1 = InputFactory_getInstance();
        total = jtemp1.MAX;
        { int index; for (index = 0; index < total; index++) {
            GameInputProcessor inputProcessorCanBeNull;
            inputProcessorCanBeNull = inputProcessorArray[JR_index((void *)(inputProcessorArray), index)];
            if (inputProcessorCanBeNull == null) {
                inputProcessorArray[JR_index((void *)(inputProcessorArray), index)] = noInputProcessor;
            }
        } }
}


