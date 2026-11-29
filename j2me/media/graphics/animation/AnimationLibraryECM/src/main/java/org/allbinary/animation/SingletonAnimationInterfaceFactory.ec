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
import "AnimationInterfaceFactoryInterface"
import "ProceduralAnimationInterfaceFactoryInterface"
import "Animation"
import "ScaleProperties"

public class SingletonAnimationInterfaceFactory : JObject
{
public:
   Animation animationInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "ProceduralAnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   SingletonAnimationInterfaceFactory jinit_SingletonAnimationInterfaceFactory_1(Animation animationInterface)
   {
      jinit_JObject_0();
      {
        this.animationInterface = animationInterface;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        return this.animationInterface;
   }
   virtual Animation getInstanceAnimation(Animation animationInterface)
   {
        return this.animationInterface;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};


void SingletonAnimationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


