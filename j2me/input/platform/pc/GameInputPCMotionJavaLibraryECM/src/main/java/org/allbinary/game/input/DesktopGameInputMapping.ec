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
import "DesktopDefaultGameInputMapping"
import "InputToGameKeyMapping"

public class DesktopGameInputMapping : PCGameInputMapping
{
public:

   DesktopGameInputMapping jinit_DesktopGameInputMapping_0()
   {
      jinit_PCGameInputMapping_0();
      return this;
   }
   virtual InputToGameKeyMapping getDefault()
   {
      DesktopDefaultGameInputMapping jtemp1;
        jtemp1 = (DesktopDefaultGameInputMapping { }).jinit_DesktopDefaultGameInputMapping_0();
        return jtemp1.getInputMapping();
   }
};


void DesktopGameInputMapping_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


