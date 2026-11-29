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
import "IndexedAnimation"
import "NullIndexedAnimationInner"
import "Animation"
import "ScaleProperties"

public class NullIndexedAnimationFactory : JObject
{
public:
   Animation NULL_ANIMATION;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "ProceduralAnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_NullIndexedAnimationFactory()
   {
    this.NULL_ANIMATION = (NullIndexedAnimationInner { }).jinit_NullIndexedAnimationInner_0();
   }
   NullIndexedAnimationFactory jinit_NullIndexedAnimationFactory_0()
   {
      jinit_JObject_0();
      jfields_NullIndexedAnimationFactory();
      {
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
        return this.NULL_ANIMATION;
   }
   virtual Animation getInstanceAnimation(Animation animationInterface)
   {
        return this.NULL_ANIMATION;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};

IndexedAnimation * NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAY;
NullIndexedAnimationFactory NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORY;

void NullIndexedAnimationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_ARRAY = ((IndexedAnimation *) JR_newArray(sizeof(IndexedAnimation), 0));
   
   NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORY = (NullIndexedAnimationFactory { }).jinit_NullIndexedAnimationFactory_0();
}

NullIndexedAnimationFactory NullIndexedAnimationFactory_getFactoryInstance()
{
        return (NullIndexedAnimationFactory_jclinit(), NullIndexedAnimationFactory_NULL_INDEXED_ANIMATION_FACTORY);
}


