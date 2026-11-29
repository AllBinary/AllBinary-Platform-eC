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
// package org.allbinary.animation.special
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "IndexedAnimation"
import "SpecialAnimationInterface"
import "IndexedAnimationBehavior"
import "AnimationBehavior"

public class SpecialAnimation : IndexedAnimation
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "SpecialAnimationInterface") || !strcmp(jname, "IndexedAnimationInterface") || !strcmp(jname, "SequentialAnimationInterface") || !strcmp(jname, "AnimationInterface") || !strcmp(jname, "SequenceInterface") || !strcmp(jname, "LocationPaintableInterface") || IndexedAnimation::jimplements(jname);
   }
   SpecialAnimation jinit_SpecialAnimation_1(AnimationBehavior animationBehavior)
   {
      {
        jinit_IndexedAnimation_1(animationBehavior);
      }
      return this;
   }
   virtual void nextFrame()
   {
        IndexedAnimationBehavior indexedAnimationBehavior;
        indexedAnimationBehavior = (((IndexedAnimationBehavior)(this.animationBehaviorP)));
        indexedAnimationBehavior.loopIndex++;
   }
   virtual void setLastFrame()
   {
   }
   virtual bool isComplete()
   {
        return false;
   }
   virtual void open()
   {
   }
   virtual void close()
   {
   }
   virtual void process()
   {
   }
};

SpecialAnimation SpecialAnimation_NULL_SPECIAL_ANIMATION;

void SpecialAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SpecialAnimation_NULL_SPECIAL_ANIMATION = (SpecialAnimation { }).jinit_SpecialAnimation_1((IndexedAnimationBehavior { }).jinit_IndexedAnimationBehavior_2(1, 250));
}

SpecialAnimation SpecialAnimation_getInstance()
{
        return (SpecialAnimation_jclinit(), SpecialAnimation_NULL_SPECIAL_ANIMATION);
}


