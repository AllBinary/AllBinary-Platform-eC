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
import "NullUtil"
import "VectorInfo"
import "BasicColor"
import "VectorAnimationFactoryInterface"
import "VectorRotationGenerator"
import "VectorExplosionGenerator"
import "IndexedAnimation"
import "Animation"

public class IndependentVectorExplosionRotationAnimationFactory : JObject
{
public:
   int * * * framePoints;
   VectorInfo vectorInfo;
   BasicColor basicColor;
   JObject vectorAnimationFactoryInterface;
   VectorExplosionGenerator vectorExplosionGenerator;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ProceduralAnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_IndependentVectorExplosionRotationAnimationFactory()
   {
      NullUtil jtemp1;
    jtemp1 = NullUtil_getInstance();
    this.framePoints = jtemp1.NULL_INT_ARRAY_ARRAY_ARRAY;
    this.vectorExplosionGenerator = VectorExplosionGenerator_getInstance();
   }
   IndependentVectorExplosionRotationAnimationFactory jinit_IndependentVectorExplosionRotationAnimationFactory_3(VectorInfo vectorInfo, BasicColor basicColor, JObject vectorAnimationFactoryInterface)
   {
      jinit_JObject_0();
      jfields_IndependentVectorExplosionRotationAnimationFactory();
      {
        this.vectorInfo = vectorInfo;
        this.basicColor = basicColor;
        this.vectorAnimationFactoryInterface = vectorAnimationFactoryInterface;
        this.init();
      }
      return this;
   }
   virtual void init()
   {
      VectorRotationGenerator jtemp2;
        jtemp2 = VectorRotationGenerator_getInstance();
        this.framePoints = (void *)(jtemp2.getInstance1(this.vectorInfo));
   }
   virtual Animation getInstanceAnimation(Animation animationInterface)
   {
        int frame;
        int * * * points;
        frame = 0;
        if (animationInterface != null) {
            IndexedAnimation rotationAnimationInterface;
            rotationAnimationInterface = ((IndexedAnimation)(animationInterface));
            frame = rotationAnimationInterface.getFrame();
        }
        points = (void *)(this.vectorExplosionGenerator.getInstance3((void *)(this.framePoints[JR_index((void *)(this.framePoints), frame)]), 6, this.vectorExplosionGenerator.ROTATION));
        return ((VectorAnimation)((void * (*)(void *, void *, void *))JR_method(this.vectorAnimationFactoryInterface, "getInstance2"))(this.vectorAnimationFactoryInterface, (void *)(points), this.basicColor));
   }
};


void IndependentVectorExplosionRotationAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


