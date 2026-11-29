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
import "PCGameInputMapping"
import "LaptopDefaultGameInputMapping"
import "InputToGameKeyMapping"

public class LaptopGameInputMapping : PCGameInputMapping
{
public:

   LaptopGameInputMapping jinit_LaptopGameInputMapping_0()
   {
      jinit_PCGameInputMapping_0();
      return this;
   }
   virtual InputToGameKeyMapping getDefault()
   {
      LaptopDefaultGameInputMapping jtemp1;
        jtemp1 = (LaptopDefaultGameInputMapping { }).jinit_LaptopDefaultGameInputMapping_0();
        return jtemp1.getInputMapping();
   }
};


void LaptopGameInputMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


