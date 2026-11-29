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
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullRotationAnimation"
import "AngleInfo"
import "AngleFactory"
import "CircularIndexUtil"
import "IndexedAnimationBehavior"
import "Graphics"

public class NullRotationAnimation2 : NullRotationAnimation
{
public:
   NullRotationAnimation2 jinit_NullRotationAnimation2_0()
   {
      AngleFactory jtemp1;
      {
        jtemp1 = AngleFactory_getInstance();
        jinit_NullRotationAnimation_3(AngleInfo_getInstance1(jtemp1.QUARTER_TOTAL_ANGLE), CircularIndexUtil_createInstance(4), (IndexedAnimationBehavior { }).jinit_IndexedAnimationBehavior_2(1, 250));
      }
      return this;
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
   }
};


void NullRotationAnimation2_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


