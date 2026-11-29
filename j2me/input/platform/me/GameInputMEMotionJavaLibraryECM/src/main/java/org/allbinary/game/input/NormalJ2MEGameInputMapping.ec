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
import "J2MEGameInputMapping"
import "NormalJ2MEDefaultGameInputMapping"
import "InputToGameKeyMapping"

public class NormalJ2MEGameInputMapping : J2MEGameInputMapping
{
public:

   NormalJ2MEGameInputMapping jinit_NormalJ2MEGameInputMapping_0()
   {
      jinit_J2MEGameInputMapping_0();
      return this;
   }
   virtual InputToGameKeyMapping getDefault()
   {
      NormalJ2MEDefaultGameInputMapping jtemp1;
        jtemp1 = (NormalJ2MEDefaultGameInputMapping { }).jinit_NormalJ2MEDefaultGameInputMapping_0();
        return jtemp1.getInputMapping();
   }
};


void NormalJ2MEGameInputMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


