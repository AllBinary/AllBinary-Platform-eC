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
import "Animation"
import "NullAnimationFactory"
import "ScaleProperties"

public class CompoundAnimationInterfaceFactory : JObject
{
public:
   JObject * basicAnimationInterfaceFactoryInterfaceArrayP;
   AnimationBehaviorFactory animationBehaviorFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "AnimationInterfaceFactoryInterface") || !strcmp(jname, "BasicAnimationInterfaceFactoryInterface") || JObject::jimplements(jname);
   }
   CompoundAnimationInterfaceFactory jinit_CompoundAnimationInterfaceFactory_2(JObject * basicAnimationInterfaceFactoryInterfaceArray, AnimationBehaviorFactory animationBehaviorFactory)
   {
      jinit_JObject_0();
      {
        this.basicAnimationInterfaceFactoryInterfaceArrayP = basicAnimationInterfaceFactoryInterfaceArray;
        this.animationBehaviorFactory = animationBehaviorFactory;
      }
      return this;
   }
   virtual Animation getInstance1(int instanceId)
   {
      JObject jtemp1;
        int size;
        Animation * animationInterfaceArray;
        size = JR_len(this.basicAnimationInterfaceFactoryInterfaceArrayP);
        animationInterfaceArray = (void *)(this.createArray(size));
        { int index; for (index = 0; index < size; index++) {
            jtemp1 = this.basicAnimationInterfaceFactoryInterfaceArrayP[JR_index((void *)(this.basicAnimationInterfaceFactoryInterfaceArrayP), index)];
            animationInterfaceArray[JR_index((void *)(animationInterfaceArray), index)] = ((Animation)((void * (*)(void *, int))JR_method(jtemp1, "getInstance1"))(jtemp1, instanceId));
        } }
        return this.createAnimation((void *)(animationInterfaceArray));
   }
   virtual Animation * createArray(int size)
   {
      NullAnimationFactory jtemp2;
        jtemp2 = NullAnimationFactory_getFactoryInstance();
        return jtemp2.EMPTY_ARRAY;
   }
   virtual Animation createAnimation(Animation * animationInterfaceArray)
   {
      NullAnimationFactory jtemp3;
        jtemp3 = NullAnimationFactory_getFactoryInstance();
        return jtemp3.getInstance1(0);
   }
   virtual JObject * getBasicAnimationInterfaceFactoryInterfaceArray()
   {
        return this.basicAnimationInterfaceFactoryInterfaceArrayP;
   }
   virtual void setInitialScale(ScaleProperties scaleProperties)
   {
      JObject jtemp4;
        int size;
        size = JR_len(this.basicAnimationInterfaceFactoryInterfaceArrayP);
        { int index; for (index = 0; index < size; index++) {
            jtemp4 = this.basicAnimationInterfaceFactoryInterfaceArrayP[JR_index((void *)(this.basicAnimationInterfaceFactoryInterfaceArrayP), index)];
            ((void (*)(void *, void *))JR_method(jtemp4, "setInitialScale"))(jtemp4, scaleProperties);
        } }
   }
};


void CompoundAnimationInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


