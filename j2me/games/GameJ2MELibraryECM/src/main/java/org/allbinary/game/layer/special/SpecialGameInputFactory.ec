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
// package org.allbinary.game.layer.special
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SpecialGameInput"

public class SpecialGameInputFactory : JObject
{
public:

   SpecialGameInputFactory jinit_SpecialGameInputFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};

SpecialGameInput SpecialGameInputFactory_NO_SPECIAL_GAME_INPUT;

void SpecialGameInputFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SpecialGameInputFactory_NO_SPECIAL_GAME_INPUT = (SpecialGameInput { }).jinit_SpecialGameInput_0();
}


