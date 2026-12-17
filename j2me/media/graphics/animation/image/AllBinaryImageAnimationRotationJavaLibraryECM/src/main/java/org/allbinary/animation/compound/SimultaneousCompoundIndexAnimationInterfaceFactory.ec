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
// package org.allbinary.animation.compound
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AnimationInterfaceFactoryInterface"
import "AnimationBehaviorFactory"
import "IndexedAnimation"
import "Animation"
import "SimultaneousCompoundIndexAnimation"
import "ScaleProperties"

public class SimultaneousCompoundIndexAnimationInterfaceFactory : JObject
{
public:
   JObject * basicAnimationInterfaceFactoryInterfaceArray;
   AnimationBehaviorFactory animationBehaviorFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   SimultaneousCompoundIndexAnimationInterfaceFactory jinit_SimultaneousCompoundIndexAnimationInterfaceFactory_2(JObject * basicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory animationBehaviorFactory)
   {
      jinit_JObject_0();
      {
        this.basicAnimationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
      JObject jtemp1;
        int size;
        IndexedAnimation * animationInterfaceArray;
        size = JR_len(this.basicAnimationInterfaceFactoryInterfaceArray);
        animationInterfaceArray = ((IndexedAnimation *) JR_newArray(sizeof(IndexedAnimation), size));
        { int index; for (index = 0; index < size; index++) {
            jtemp1 = this.basicAnimationInterfaceFactoryInterfaceArray[JR_index((void *)(this.basicAnimationInterfaceFactoryInterfaceArray), index)];
            animationInterfaceArray[JR_index((void *)(animationInterfaceArray), index)] = ((IndexedAnimation)(((Animation)((void * (*)(void *, int))JR_method(jtemp1, "getInstance1"))(jtemp1, instanceId))));
        } }
        return this.getOrCreate((void *)(animationInterfaceArray));
   }
   virtual Animation getOrCreate(IndexedAnimation * animationInterfaceArray)
   {
        return (SimultaneousCompoundIndexAnimation { }).jinit_SimultaneousCompoundIndexAnimation_2((void *)(animationInterfaceArray), this.animationBehaviorFactory.getOrCreateInstance());
   }
   virtual JObject * getBasicAnimationInterfaceFactoryInterfaceArray()
   {
        return this.basicAnimationInterfaceFactoryInterfaceArray;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
   }
};


void SimultaneousCompoundIndexAnimationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


