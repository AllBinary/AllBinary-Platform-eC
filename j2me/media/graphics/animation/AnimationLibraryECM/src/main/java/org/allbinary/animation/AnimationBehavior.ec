/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

public class AnimationBehavior : JObject
{
public:

   AnimationBehavior jinit_AnimationBehavior_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void reset()
   {
   }
};

AnimationBehavior AnimationBehavior_instance;

void AnimationBehavior_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AnimationBehavior_instance = (AnimationBehavior { }).jinit_AnimationBehavior_0();
}

AnimationBehavior AnimationBehavior_getInstance()
{
        return (AnimationBehavior_jclinit(), AnimationBehavior_instance);
}


