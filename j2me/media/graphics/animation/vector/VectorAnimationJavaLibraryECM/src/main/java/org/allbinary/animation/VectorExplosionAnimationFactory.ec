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
import "ProceduralAnimationInterfaceFactoryInterface"
import "VectorExplosionGenerator"
import "BasicColorFactory"
import "BasicColor"
import "AnimationBehaviorFactory"
import "VectorAnimationInterface"
import "VectorRotationAnimation"
import "Animation"

public class VectorExplosionAnimationFactory : JObject
{
public:
   VectorExplosionGenerator vectorExplosionGenerator;
   BasicColor basicColor;
   AnimationBehaviorFactory animationBehaviorFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProceduralAnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_VectorExplosionAnimationFactory()
   {
      BasicColorFactory jtemp1;
    this.vectorExplosionGenerator = VectorExplosionGenerator_getInstance();
    jtemp1 = BasicColorFactory_getInstance();
    this.basicColor = jtemp1.WHITE;
   }
   VectorExplosionAnimationFactory jinit_VectorExplosionAnimationFactory_2(BasicColor basicColor, AnimationBehaviorFactory animationBehaviorFactory)
   {
      jinit_JObject_0();
      jfields_VectorExplosionAnimationFactory();
      {
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.setBasicColorP(basicColor);
      }
      return this;
   }
   virtual Animation getInstanceAnimation(Animation animationInterface)
   {
        JObject vectorRotationAnimationInterface;
        int frame;
        int * * framePoints;
        int * * * points;
        vectorRotationAnimationInterface = ((JObject)(animationInterface));
        frame = ((int (*)(void *))JR_method(vectorRotationAnimationInterface, "getFrame"))(vectorRotationAnimationInterface);
        framePoints = (void *)(((int * *)((void * (*)(void *, int))JR_method(vectorRotationAnimationInterface, "getPoints"))(vectorRotationAnimationInterface, frame)));
        points = (void *)(this.vectorExplosionGenerator.getInstance3((void *)(framePoints), 6, this.vectorExplosionGenerator.ROTATION));
        return (VectorRotationAnimation { }).jinit_VectorRotationAnimation_3((void *)(points), this.getBasicColorP(), this.animationBehaviorFactory.getOrCreateInstance());
   }
   void setBasicColorP(BasicColor basicColor)
   {
        this.basicColor = basicColor;
   }
   BasicColor getBasicColorP()
   {
        return this.basicColor;
   }
};


void VectorExplosionAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


