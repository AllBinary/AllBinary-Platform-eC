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
import "AnimationBehavior"

public class AnimationBehaviorFactory : JObject
{
public:

   AnimationBehaviorFactory jinit_AnimationBehaviorFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual AnimationBehavior getOrCreateInstance()
   {
        return AnimationBehavior_getInstance();
   }
};

AnimationBehaviorFactory AnimationBehaviorFactory_instance;

void AnimationBehaviorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AnimationBehaviorFactory_instance = (AnimationBehaviorFactory { }).jinit_AnimationBehaviorFactory_0();
}

AnimationBehaviorFactory AnimationBehaviorFactory_getInstance()
{
        return (AnimationBehaviorFactory_jclinit(), AnimationBehaviorFactory_instance);
}


