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
import "NullUtil"
import "BasicColorFactory"
import "BasicColor"
import "AnimationBehaviorFactory"
import "VectorRotationAnimation"
import "Animation"
import "ScaleProperties"

public class VectorRotationAnimationInterfaceFactory : JObject
{
public:
   int * * * currentPoints;
   BasicColor basicColor;
   AnimationBehaviorFactory animationBehaviorFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_VectorRotationAnimationInterfaceFactory()
   {
      NullUtil jtemp1;
      BasicColorFactory jtemp2;
    jtemp1 = NullUtil_getInstance();
    this.currentPoints = jtemp1.NULL_INT_ARRAY_ARRAY_ARRAY;
    jtemp2 = BasicColorFactory_getInstance();
    this.basicColor = jtemp2.WHITE;
   }
   VectorRotationAnimationInterfaceFactory jinit_VectorRotationAnimationInterfaceFactory_3(int * * * currentPoints, BasicColor basicColor, AnimationBehaviorFactory animationBehaviorFactory)
   {
      jinit_JObject_0();
      jfields_VectorRotationAnimationInterfaceFactory();
      {
        this.currentPoints = currentPoints;
        this.setBasicColorP(basicColor);
        this.animationBehaviorFactory = animationBehaviorFactory;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        return (VectorRotationAnimation { }).jinit_VectorRotationAnimation_3((void *)(this.currentPoints), this.getBasicColorP(), this.animationBehaviorFactory.getOrCreateInstance());
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        this.basicColor = basicColor;
   }
   virtual BasicColor getBasicColorP()
   {
        return this.basicColor;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};


void VectorRotationAnimationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


