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
import "IndexedAnimation"
import "CompoundAnimationInterface"
import "CircularIndexUtil"
import "Animation"
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Graphics"
import "GL"

public class CompoundIndexedAnimation : IndexedAnimation
{
public:
   CircularIndexUtil circularIndexUtil;
   Animation * animationInterfaceArray;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CompoundAnimationInterface") || !strcmp(jname, "AnimationInterface") || !strcmp(jname, "LocationPaintableInterface") || IndexedAnimation::jimplements(jname);
   }
   CompoundIndexedAnimation jinit_CompoundIndexedAnimation_2(Animation * animationInterfaceArray, AnimationBehavior animationBehavior)
   {
      {
        jinit_IndexedAnimation_1(animationBehavior);
        this.animationInterfaceArray = animationInterfaceArray;
        this.circularIndexUtil = CircularIndexUtil_createInstance(JR_len(this.animationInterfaceArray));
      }
      return this;
   }
   virtual void setFrame(int index)
   {
        IndexedAnimation indexedAnimation;
        indexedAnimation = ((IndexedAnimation)(this.animationInterfaceArray[this.circularIndexUtil.getIndex()]));
        indexedAnimation.setFrame(index);
   }
   virtual int getFrame()
   {
        IndexedAnimation indexedAnimation;
        indexedAnimation = ((IndexedAnimation)(this.animationInterfaceArray[this.circularIndexUtil.getIndex()]));
        return indexedAnimation.getFrame();
   }
   virtual int getSize()
   {
        IndexedAnimation indexedAnimation;
        indexedAnimation = ((IndexedAnimation)(this.animationInterfaceArray[this.circularIndexUtil.getIndex()]));
        return indexedAnimation.getSize();
   }
   virtual void previousFrame()
   {
        IndexedAnimation indexedAnimation;
        indexedAnimation = ((IndexedAnimation)(this.animationInterfaceArray[this.circularIndexUtil.getIndex()]));
        indexedAnimation.previousFrame();
   }
   virtual void setSequence(int * sequence)
   {
   }
   virtual int * getSequence()
   {
        return PrimitiveIntUtil_getArrayInstance();
   }
   virtual void nextFrame()
   {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].nextFrame();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].paintXY(graphics, x, y);
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
        this.animationInterfaceArray[this.circularIndexUtil.getIndex()].paintThreedXYZ(graphics, x, y, z);
   }
   virtual IndexedAnimation getCurrentAnimation()
   {
        return ((IndexedAnimation)(this.animationInterfaceArray[this.circularIndexUtil.getIndex()]));
   }
   virtual void nextAnimation()
   {
        int frame;
        frame = this.getFrame();
        this.circularIndexUtil.next();
        this.setFrame(frame);
   }
   virtual void previousAnimation()
   {
        int frame;
        frame = this.getFrame();
        this.circularIndexUtil.previous();
        this.setFrame(frame);
   }
   virtual void setAnimation(int index)
   {
        int frame;
        frame = this.getFrame();
        this.circularIndexUtil.setIndex(index);
        this.setFrame(frame);
   }
   virtual Animation * getAnimationInterfaceArray()
   {
        return this.animationInterfaceArray;
   }
   virtual void setAnimationInterfaceArray(Animation * animationInterfaceArray)
   {
        this.animationInterfaceArray = animationInterfaceArray;
   }
   virtual void set_(JObject gl)
   {
      int jtemp1;
        index--; jtemp1 = index;
        { int index; for (index = JR_len(this.animationInterfaceArray); jtemp1 >= 0; ) {
            this.animationInterfaceArray[index].set_(gl);
        } }
   }
};


void CompoundIndexedAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


