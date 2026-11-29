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
import "Animation"
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Graphics"

public class SimultaneousCompoundIndexedAnimation : IndexedAnimation
{
public:
   Animation * animationInterfaceArray;
   SimultaneousCompoundIndexedAnimation jinit_SimultaneousCompoundIndexedAnimation_2(Animation * animationInterfaceArray, AnimationBehavior animationBehavior)
   {
      {
        jinit_IndexedAnimation_1(animationBehavior);
        this.animationInterfaceArray = animationInterfaceArray;
      }
      return this;
   }
   virtual void setFrame(int frameIndex)
   {
      int jtemp1;
        IndexedAnimation indexedAnimation;
        indexedAnimation = null;
        index--; jtemp1 = index;
        { int index; for (index = JR_len(this.animationInterfaceArray); jtemp1 >= 0; ) {
            indexedAnimation = ((IndexedAnimation)(this.animationInterfaceArray[index]));
            indexedAnimation.setFrame(frameIndex);
        } }
   }
   virtual int getFrame()
   {
        IndexedAnimation indexedAnimation;
        indexedAnimation = ((IndexedAnimation)(this.animationInterfaceArray[0]));
        return indexedAnimation.getFrame();
   }
   virtual int getSize()
   {
        IndexedAnimation indexedAnimation;
        indexedAnimation = ((IndexedAnimation)(this.animationInterfaceArray[0]));
        return indexedAnimation.getSize();
   }
   virtual void previousFrame()
   {
      int jtemp2;
        IndexedAnimation indexedAnimation;
        indexedAnimation = null;
        index--; jtemp2 = index;
        { int index; for (index = JR_len(this.animationInterfaceArray); jtemp2 >= 0; ) {
            indexedAnimation = ((IndexedAnimation)(this.animationInterfaceArray[index]));
            indexedAnimation.previousFrame();
        } }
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
      int jtemp3;
        index--; jtemp3 = index;
        { int index; for (index = JR_len(this.animationInterfaceArray); jtemp3 >= 0; ) {
            this.animationInterfaceArray[index].nextFrame();
        } }
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        int size;
        size = JR_len(this.animationInterfaceArray);
        { int index; for (index = 0; index < size; index++) {
            this.animationInterfaceArray[index].paintXY(graphics, x, y);
        } }
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
        int size;
        size = JR_len(this.animationInterfaceArray);
        { int index; for (index = 0; index < size; index++) {
            this.animationInterfaceArray[index].paintThreedXYZ(graphics, x, y, z);
        } }
   }
   virtual Animation * getAnimationInterfaceArray()
   {
        return this.animationInterfaceArray;
   }
   virtual void setAnimationInterfaceArray(Animation * animationInterfaceArray)
   {
        this.animationInterfaceArray = animationInterfaceArray;
   }
};


void SimultaneousCompoundIndexedAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


