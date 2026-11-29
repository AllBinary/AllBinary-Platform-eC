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
// package org.allbinary.animation.transition.shake
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ShakeAnimationListener"

public class NoShakeAnimationListener : ShakeAnimationListener
{
public:

   NoShakeAnimationListener jinit_NoShakeAnimationListener_0()
   {
      jinit_ShakeAnimationListener_0();
      return this;
   }
};

ShakeAnimationListener NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENER;

void NoShakeAnimationListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoShakeAnimationListener_NO_SHAKE_ANIMATION_LISTENER = (NoShakeAnimationListener { }).jinit_NoShakeAnimationListener_0();
}


