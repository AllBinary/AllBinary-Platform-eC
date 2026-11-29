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
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Graphics"
import "GL"

public class SimultaneousCompoundIndexAnimation : IndexedAnimation
{
public:
   IndexedAnimation * animationInterfaceArray;
   SimultaneousCompoundIndexAnimation jinit_SimultaneousCompoundIndexAnimation_2(IndexedAnimation * animationInterfaceArray, AnimationBehavior animationBehavior)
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
        index--; jtemp1 = index;
        { int index; for (index = JR_len(this.animationInterfaceArray); jtemp1 >= 0; ) {
            this.animationInterfaceArray[index].setFrame(frameIndex);
        } }
   }
   virtual int getFrame()
   {
        return this.animationInterfaceArray[0].getFrame();
   }
   virtual int getAnimationSize()
   {
        return this.animationInterfaceArray[0].getAnimationSize();
   }
   virtual int getSize()
   {
        return this.animationInterfaceArray[0].getSize();
   }
   virtual void previousFrame()
   {
      int jtemp2;
        index--; jtemp2 = index;
        { int index; for (index = JR_len(this.animationInterfaceArray); jtemp2 >= 0; ) {
            this.animationInterfaceArray[index].previousFrame();
        } }
   }
   virtual void nextFrame()
   {
      int jtemp3;
        index--; jtemp3 = index;
        { int index; for (index = JR_len(this.animationInterfaceArray); jtemp3 >= 0; ) {
            this.animationInterfaceArray[index].nextFrame();
        } }
   }
   virtual void setSequence(int * sequence)
   {
   }
   virtual int * getSequence()
   {
        return PrimitiveIntUtil_getArrayInstance();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
      int jtemp4;
        index--; jtemp4 = index;
        { int index; for (index = JR_len(this.animationInterfaceArray); jtemp4 >= 0; ) {
            this.animationInterfaceArray[index].paintXY(graphics, x, y);
        } }
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
      int jtemp5;
        index--; jtemp5 = index;
        { int index; for (index = JR_len(this.animationInterfaceArray); jtemp5 >= 0; ) {
            this.animationInterfaceArray[index].paintThreedXYZ(graphics, x, y, z);
        } }
   }
   virtual void set_(JObject gl)
   {
      int jtemp6;
        index--; jtemp6 = index;
        { int index; for (index = JR_len(this.animationInterfaceArray); jtemp6 >= 0; ) {
            this.animationInterfaceArray[index].set_(gl);
        } }
   }
   virtual IndexedAnimation * getAnimationInterfaceArray()
   {
        return this.animationInterfaceArray;
   }
   virtual void setAnimationInterfaceArray(IndexedAnimation * animationInterfaceArray)
   {
        this.animationInterfaceArray = animationInterfaceArray;
   }
};


void SimultaneousCompoundIndexAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


