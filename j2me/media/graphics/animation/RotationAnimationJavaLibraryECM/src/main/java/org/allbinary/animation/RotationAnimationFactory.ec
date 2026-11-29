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
import "AngleFactory"
import "GameConfigurationCentral"
import "NullRotationAnimation"
import "AngleInfo"
import "AnimationBehavior"
import "Animation"
import "ScaleProperties"

public class RotationAnimationFactory : JObject
{
public:
   short totalAngle;
   short angleIncrement;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "ProceduralAnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   RotationAnimationFactory jinit_RotationAnimationFactory_2(short totalAngle, short angleIncrement)
   {
      jinit_JObject_0();
      {
        this.totalAngle = totalAngle;
        this.angleIncrement = angleIncrement;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        return NullRotationAnimation_createTotalAngle(AngleInfo_getInstance1(this.angleIncrement), this.totalAngle, AnimationBehavior_getInstance());
   }
   virtual Animation getInstanceAnimation(Animation animationInterface)
   {
        return NullRotationAnimation_createTotalAngle(AngleInfo_getInstance1(this.angleIncrement), this.totalAngle, AnimationBehavior_getInstance());
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};


void RotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

RotationAnimationFactory RotationAnimationFactory_createFactory()
{
      AngleFactory jtemp1;
      GameConfigurationCentral jtemp2;
        short totalAngle;
        jtemp1 = AngleFactory_getInstance();
        totalAngle = jtemp1.TOTAL_ANGLE;
        jtemp2 = GameConfigurationCentral_getInstance();
        return (RotationAnimationFactory { }).jinit_RotationAnimationFactory_2(totalAngle, ((short) (((int) totalAngle) / jtemp2.getGameControlFidelity())));
}


