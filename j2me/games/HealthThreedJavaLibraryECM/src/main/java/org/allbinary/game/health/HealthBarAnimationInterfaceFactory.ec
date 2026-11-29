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
// package org.allbinary.game.health
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnimationInterfaceFactoryInterface"
import "ProceduralAnimationInterfaceFactoryInterface"
import "HealthBarThreedAnimation"
import "HealthBarAnimation"
import "AllBinaryLayer"
import "Animation"
import "ScaleProperties"

public class HealthBarAnimationInterfaceFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "ProceduralAnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   HealthBarAnimationInterfaceFactory jinit_HealthBarAnimationInterfaceFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual HealthBarAnimation getInstanceByLocation(AllBinaryLayer layerInterface, int location)
   {
        return (HealthBarThreedAnimation { }).jinit_HealthBarThreedAnimation_2(layerInterface, location);
   }
   virtual Animation getInstance1(int instanceId)
   {
        return null;
   }
   virtual Animation getInstanceAnimation(Animation animationInterface)
   {
        return null;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};


void HealthBarAnimationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


